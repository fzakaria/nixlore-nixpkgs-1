From: "sxmair" <sxmair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Fri, 11 Jul 2025 08:42:53 +0000
Message-ID: <421200.rc2200092763@nixpkgs.nixlore.dev>
In-Reply-To: <421200.rc2200067224@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev> <421200.rc2200067224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#discussion_r2200092763
X-GitHub-Login: sxmair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jib-cli/package.nix b/pkgs/by-name/ji/jib-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  installCheckPhase = ''
> +    echo "Checking installed jib version..."
> +    $out/bin/jib --version
> +    echo "No additional install checks."
> +  '';

Hi @Prince213 
for some reason, without these lines stated above, its causing an error during build, which basically expects the path to be "jib-cli" based on `pname`. But if i were to adhere to that, I would have to change the path in line 35 from `$out/bin/jib` to `$out/bin/jib-cli` and i would also have to change the meta.mainProgram from `jib` to `jib-cli` right? And for this maybe you can advice if that is okay (changing jib to jib-cli for path and meta.mainProgram).

error log when i run `nix-build -A jib-cli` when i remove lines 40-44.

```
➜  new-nixpkgs git:(add-jib-cli) ✗ nix-build -A jib-cli                                              
this derivation will be built:
  /nix/store/9nqqbbw31rxg8zih1vislhiihvh9acpj-jib-cli-0.13.0.drv
building '/nix/store/9nqqbbw31rxg8zih1vislhiihvh9acpj-jib-cli-0.13.0.drv'...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/jhv50flcblsjjk1yd2jmccfpcwkl5m84-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: installPhase
Running phase: fixupPhase
stripping java archives in /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/failureaccess-1.0.1.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/failureaccess-1.0.1.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jib-plugins-extension-common-0.2.0.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jib-plugins-extension-common-0.2.0.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jackson-annotations-2.15.2.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jackson-annotations-2.15.2.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/commons-lang3-3.14.0.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/commons-lang3-3.14.0.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jib-cli-0.13.0.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jib-cli-0.13.0.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/checker-qual-3.33.0.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/checker-qual-3.33.0.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/commons-text-1.10.0.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/commons-text-1.10.0.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/snakeyaml-2.0.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/snakeyaml-2.0.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/error_prone_annotations-2.18.0.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/error_prone_annotations-2.18.0.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jackson-dataformat-yaml-2.15.2.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jackson-dataformat-yaml-2.15.2.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/grpc-context-1.27.2.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/grpc-context-1.27.2.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/google-auth-library-credentials-1.10.0.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/google-auth-library-credentials-1.10.0.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/google-auth-library-oauth2-http-1.10.0.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/google-auth-library-oauth2-http-1.10.0.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/guava-32.1.2-jre.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/guava-32.1.2-jre.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/google-http-client-gson-1.42.2.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/google-http-client-gson-1.42.2.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/google-http-client-apache-v2-1.42.2.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/google-http-client-apache-v2-1.42.2.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/httpclient-4.5.13.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/httpclient-4.5.13.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jackson-databind-2.15.2.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jackson-databind-2.15.2.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/commons-compress-1.26.0.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/commons-compress-1.26.0.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/google-http-client-1.42.2.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/google-http-client-1.42.2.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/j2objc-annotations-2.8.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/j2objc-annotations-2.8.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/auto-value-annotations-1.9.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/auto-value-annotations-1.9.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/opencensus-api-0.31.1.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/opencensus-api-0.31.1.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/opencensus-contrib-http-util-0.31.1.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/opencensus-contrib-http-util-0.31.1.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/gson-2.9.0.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/gson-2.9.0.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jsr305-3.0.2.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jsr305-3.0.2.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/picocli-4.7.4.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/picocli-4.7.4.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/commons-logging-1.2.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/commons-logging-1.2.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jib-plugins-common-0.1.0-SNAPSHOT.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jib-plugins-common-0.1.0-SNAPSHOT.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/commons-codec-1.11.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/commons-codec-1.11.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/listenablefuture-9999.0-empty-to-avoid-conflict-with-guava.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/listenablefuture-9999.0-empty-to-avoid-conflict-with-guava.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/httpcore-4.4.15.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/httpcore-4.4.15.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/commons-io-2.15.1.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/commons-io-2.15.1.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jib-build-plan-0.4.0.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jib-build-plan-0.4.0.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jackson-core-2.15.2.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jackson-core-2.15.2.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/asm-9.5.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/asm-9.5.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jib-core-0.27.1-SNAPSHOT.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jib-core-0.27.1-SNAPSHOT.jar
stripping java archive /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jackson-datatype-jsr310-2.15.2.jar
Normalized /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib/jackson-datatype-jsr310-2.15.2.jar
shrinking RPATHs of ELF executables and libraries in /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0
checking for references to /build/ in /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0...
patching script interpreter paths in /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0
stripping (with command strip and flags -S -p) in  /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/lib /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/bin
Running phase: installCheckPhase
Executing versionCheckPhase
versionCheckHook: /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0/bin/jib-cli was not found, or is not an executable
error: Cannot build '/nix/store/9nqqbbw31rxg8zih1vislhiihvh9acpj-jib-cli-0.13.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/m5gkl5ysvr7j20hsqnnacf0mw0fpcpl5-jib-cli-0.13.0

```
