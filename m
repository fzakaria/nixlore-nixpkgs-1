From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_anki_25.02.5_=E2=86=92_25.07?=
Date: Mon, 07 Jul 2025 16:27:10 +0000
Message-ID: <422471.c3045826911@nixpkgs.nixlore.dev>
In-Reply-To: <422471@nixpkgs.nixlore.dev>
References: <422471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422471#issuecomment-3045826911
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like you forgot to ping the maintainers
@euank
@junestepp
@oxij

I attempted to update it, but I didn't figure out how to feed the dependency cache to uv.
~~I guess I'll never figure out how to do python packaging.~~
`(Caused by: failed to lookup address information: Temporary failure in name resolution)`

Patches:
https://aur.archlinux.org/cgit/aur.git/plain/fix-offline-uv-build.patch?h=anki&id=475dc7b87cccae1055007c6366c585638a18942c

```diff
diff --git a/pkgs/games/anki/patches/skip-formatting-python-code.patch b/pkgs/games/anki/patches/skip-formatting-python-code.patch
index c471c6ecb325..452bf76cd321 100644
--- a/pkgs/games/anki/patches/skip-formatting-python-code.patch
+++ b/pkgs/games/anki/patches/skip-formatting-python-code.patch
@@ -16,6 +16,6 @@ index 6361c633e..6b16d3ec1 100644
          os.environ["USERPROFILE"] = os.environ["HOME"]
      with open(path, "wb") as file:
          file.write(code.encode("utf8"))
--    subprocess.run([sys.executable, "-m", "black", "-q", path], check=True)
+-    subprocess.run([sys.executable, "-m", "ruff", "format", "-q", path], check=True)
 --
 2.42.0
```

```diff
diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index 89ba530f909b..938da02cf580 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -22,6 +22,7 @@
   writeShellScriptBin,
   yarn,
   yarn-berry_4,
+  uv,
 
   swift,
 
@@ -32,12 +33,12 @@ let
   yarn-berry = yarn-berry_4;
 
   pname = "anki";
-  version = "25.02.5";
-  rev = "29192d156ae60d6ce35e80ccf815a8331c9db724";
+  version = "25.07.1";
+  rev = "a83a6b5928c6563d12e7b66d4f7b7b2f51b6f22b";
 
-  srcHash = "sha256-lx3tK57gcQpwmiqUzO6iU7sE31LPFp6s80prYaB2jHE=";
-  cargoHash = "sha256-BPCfeUiZ23FdZaF+zDUrRZchauNZWQ3gSO+Uo9WRPes=";
-  yarnHash = "sha256-3G+9N3xOzog3XDCKDQJCY/6CB3i6oXixRgxEyv7OG3U=";
+  srcHash = "sha256-OiyuvSRJu6urjf5b78F8A5Z/zoOXoErCpzCKcxNm8Jk=";
+  cargoHash = "sha256-611vbe0RtmaCuEkX4wEtjvuYkOGGrxkl/r2KeRzrdnk=";
+  yarnHash = "sha256-Hb3HGIB0HPM6LXkfLIbPONFBTqWPdTrvYP2CeUsIVTE=";
 
   src = fetchFromGitHub {
     owner = "ankitects";
@@ -95,6 +96,7 @@ python3.pkgs.buildPythonApplication rec {
     ./patches/skip-formatting-python-code.patch
     # Used in with-addons.nix
     ./patches/allow-setting-addons-folder.patch
+    ./patches/fix-offline-uv-build.patch
   ];
 
   inherit cargoDeps;
@@ -205,6 +207,10 @@ python3.pkgs.buildPythonApplication rec {
     NODE_BINARY = lib.getExe nodejs;
     PROTOC_BINARY = lib.getExe protobuf;
     PYTHON_BINARY = lib.getExe python3;
+    UV_BINARY = lib.getExe uv;
+    UV_NO_MANAGED_PYTHON = "1";
+    UV_PYTHON_DOWNLOADS = "never";
+    UV_OFFLINE = "1";
   };
 
   buildPhase = ''
@@ -214,8 +220,10 @@ python3.pkgs.buildPythonApplication rec {
     mkdir -p out/pylib/anki .git
 
     echo ${builtins.substring 0 8 rev} > out/buildhash
+    echo ${python3.version} > .python-version
 
-    ln -vsf ${pyEnv} ./out/pyenv
+    cp -r ${pyEnv} ./out/pyenv
+    chmod u+w ./out/pyenv/
 
     mv node_modules out
```

Anki also no longer provide the -bin version, we should drop it.
