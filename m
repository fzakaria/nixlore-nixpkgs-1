From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: Enable new extra test
Date: Sat, 17 May 2025 03:13:06 +0000
Message-ID: <407077.rc2093862309@nixpkgs.nixlore.dev>
In-Reply-To: <407077.patch.a9a90f4bada7@nixpkgs.nixlore.dev>
References: <407077@nixpkgs.nixlore.dev> <407077.patch.a9a90f4bada7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407077#discussion_r2093862309
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -177,6 +181,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # set up NIX_REDIRECTS for direct invocations
>      set -a; source ~/.ssh/environment.base; set +a
> +
> +    # The extra tests check PKCS#11 interactions, which softhsm emulates with software only
> +    substituteInPlace regress/test-exec.sh \
> +      --replace /usr/local/lib/softhsm/libsofthsm2.so ${lib.getLib softhsm}/lib/softhsm/libsofthsm2.so

I was able to make all this optional on Darwin and musl and confirmed that the rest work. These are also broken on Musl:
```
diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 5fec63e06a4f..20db9be75371 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -134,69 +134,75 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = false;
   enableParallelChecking = false;
-  nativeCheckInputs = [
-    openssl
-    softhsm
-  ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) hostname;
-  preCheck = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
-    # construct a dummy HOME
-    export HOME=$(realpath ../dummy-home)
-    mkdir -p ~/.ssh
-
-    # construct a dummy /etc/passwd file for the sshd under test
-    # to use to look up the connecting user
-    DUMMY_PASSWD=$(realpath ../dummy-passwd)
-    cat > $DUMMY_PASSWD <<EOF
-    $(whoami)::$(id -u):$(id -g)::$HOME:$SHELL
-    EOF
-
-    # we need to NIX_REDIRECTS /etc/passwd both for processes
-    # invoked directly and those invoked by the "remote" session
-    cat > ~/.ssh/environment.base <<EOF
-    NIX_REDIRECTS=/etc/passwd=$DUMMY_PASSWD
-    LD_PRELOAD=${libredirect}/lib/libredirect.so
-    EOF
-
-    # use an ssh environment file to ensure environment is set
-    # up appropriately for build environment even when no shell
-    # is invoked by the ssh session. otherwise the PATH will
-    # only contain default unix paths like /bin which we don't
-    # have in our build environment
-    cat - regress/test-exec.sh > regress/test-exec.sh.new <<EOF
-    cp $HOME/.ssh/environment.base $HOME/.ssh/environment
-    echo "PATH=\$PATH" >> $HOME/.ssh/environment
-    EOF
-    mv regress/test-exec.sh.new regress/test-exec.sh
-
-    # explicitly enable the PermitUserEnvironment feature
-    substituteInPlace regress/test-exec.sh \
-      --replace \
-        'cat << EOF > $OBJ/sshd_config' \
-        $'cat << EOF > $OBJ/sshd_config\n\tPermitUserEnvironment yes'
-
-    # some tests want to use files under /bin as example files
-    for f in regress/sftp-cmds.sh regress/forwarding.sh; do
-      substituteInPlace $f --replace '/bin' "$(dirname $(type -p ls))"
-    done
-
-    # set up NIX_REDIRECTS for direct invocations
-    set -a; source ~/.ssh/environment.base; set +a
-
-    # The extra tests check PKCS#11 interactions, which softhsm emulates with software only
-    substituteInPlace regress/test-exec.sh \
-      --replace /usr/local/lib/softhsm/libsofthsm2.so ${lib.getLib softhsm}/lib/softhsm/libsofthsm2.so
-  '';
+  nativeCheckInputs =
+    [
+      openssl
+    ]
+    ++ lib.optional (!stdenv.hostPlatform.isDarwin) hostname
+    ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) softhsm;
+  preCheck =
+    lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+      # construct a dummy HOME
+      export HOME=$(realpath ../dummy-home)
+      mkdir -p ~/.ssh
+
+      # construct a dummy /etc/passwd file for the sshd under test
+      # to use to look up the connecting user
+      DUMMY_PASSWD=$(realpath ../dummy-passwd)
+      cat > $DUMMY_PASSWD <<EOF
+      $(whoami)::$(id -u):$(id -g)::$HOME:$SHELL
+      EOF
+
+      # we need to NIX_REDIRECTS /etc/passwd both for processes
+      # invoked directly and those invoked by the "remote" session
+      cat > ~/.ssh/environment.base <<EOF
+      NIX_REDIRECTS=/etc/passwd=$DUMMY_PASSWD
+      LD_PRELOAD=${libredirect}/lib/libredirect.so
+      EOF
+
+      # use an ssh environment file to ensure environment is set
+      # up appropriately for build environment even when no shell
+      # is invoked by the ssh session. otherwise the PATH will
+      # only contain default unix paths like /bin which we don't
+      # have in our build environment
+      cat - regress/test-exec.sh > regress/test-exec.sh.new <<EOF
+      cp $HOME/.ssh/environment.base $HOME/.ssh/environment
+      echo "PATH=\$PATH" >> $HOME/.ssh/environment
+      EOF
+      mv regress/test-exec.sh.new regress/test-exec.sh
+
+      # explicitly enable the PermitUserEnvironment feature
+      substituteInPlace regress/test-exec.sh \
+        --replace \
+          'cat << EOF > $OBJ/sshd_config' \
+          $'cat << EOF > $OBJ/sshd_config\n\tPermitUserEnvironment yes'
+
+      # some tests want to use files under /bin as example files
+      for f in regress/sftp-cmds.sh regress/forwarding.sh; do
+        substituteInPlace $f --replace '/bin' "$(dirname $(type -p ls))"
+      done
+
+      # set up NIX_REDIRECTS for direct invocations
+      set -a; source ~/.ssh/environment.base; set +a
+    ''
+    + lib.optionalString (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) ''
+      # The extra tests check PKCS#11 interactions, which softhsm emulates with software only
+      substituteInPlace regress/test-exec.sh \
+        --replace /usr/local/lib/softhsm/libsofthsm2.so ${lib.getLib softhsm}/lib/softhsm/libsofthsm2.so
+    '';
   # integration tests hard to get working on darwin with its shaky
   # sandbox
   # t-exec tests fail on musl
   checkTarget =
-    lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) "t-exec"
+    lib.optionals (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) [
+      "t-exec"
+      "extra-tests"
+    ]
     # other tests are less demanding of the environment
     ++ [
       "unit"
       "file-tests"
       "interop-tests"
-      "extra-tests"
     ];
 
   postInstall = ''
```
