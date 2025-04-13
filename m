From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/zitadel: buf resiliency & update script
Date: Sun, 13 Apr 2025 22:39:27 +0000
Message-ID: <389737.rc2041232725@nixpkgs.nixlore.dev>
In-Reply-To: <389737.rc2041202979@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev> <389737.rc2041202979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737#discussion_r2041232725
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
> @@ -72,20 +101,31 @@ let
> [...]
> 
>        buildPhase = ''
> +        runHook preBuild
> +
> +        yq --inplace '.deps = []' proto/buf.yaml
> +        yq --inplace '.deps = []' proto/buf.lock
> +        yq eval-all --inplace '[ select(fileIndex == 0),select(fileIndex == 1) ] | .[0].directories += .[1] | .[0]' buf.work.yaml - <<"END"
> +        ${builtins.toJSON (builtins.attrNames generatedSrc.protobufDeps)}

Small addendum: I did it specifically because I didn't know how `--inplace` and passing the additional file would interact.

Either way I just tried applying this:
```diff
diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index 41b2e6e75..29eece5b1 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -104,14 +104,15 @@ let
         yq-go
       ];

+      protobufReplacements = builtins.toJSON (builtins.attrNames generatedSrc.protobufDeps);
+      passAsFile = [ "protobufReplacements" ];
+
       buildPhase = ''
         runHook preBuild

         yq --inplace '.deps = []' proto/buf.yaml
         yq --inplace '.deps = []' proto/buf.lock
-        yq eval-all --inplace '[ select(fileIndex == 0),select(fileIndex == 1) ] | .[0].directories += .[1] | .[0]' buf.work.yaml - <<"END"
-        ${builtins.toJSON (builtins.attrNames generatedSrc.protobufDeps)}
-        END
+        yq eval-all --inplace '[ select(fileIndex == 0),select(fileIndex == 1) ] | .[0].directories += .[1] | .[0]' buf.work.yaml $protobufReplacements
         ${lib.concatLines (
           lib.flip lib.mapAttrsToList generatedSrc.protobufDeps (
             name: dep: "cp -r ${fetchProtobufDep dep} ${name}"
```
and it bailed with:
```text
DEBUG   buffetch termination found      {"curDirPath": "build/source", "path": "build/source"}
DEBUG   buffetch termination found      {"curDirPath": ".", "path": "."}
DEBUG   github.com/bufbuild/buf/private/buf/bufworkspace.(*workspaceProvider).getWorkspaceForBucketAndModuleDirPathsV1Beta1OrV1 {"duration": "5.26µs"}
DEBUG   github.com/bufbuild/buf/private/buf/bufctl.(*controller).getWorkspaceForSourceRef       {"duration": "577.522µs"}
DEBUG   github.com/bufbuild/buf/private/bufpkg/bufimage.BuildImage      {"duration": "60.447563ms"}
proto/zitadel/object.proto:4:8:import "protoc-gen-openapiv2/options/annotations.proto": file does not exist
```
Unless I somehow messed up the patch, I don't think this will work.
