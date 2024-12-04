From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Wed, 04 Dec 2024 07:29:45 +0000
Message-ID: <357718.rc1868848063@nixpkgs.nixlore.dev>
In-Reply-To: <357718.rc1867546275@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev> <357718.rc1867546275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#discussion_r1868848063
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "-X github.com/cloudquery/cloudquery/cli/cmd.Version=${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/cloudquery
> +    rm $out/bin/gen
> +  '';
> +

> With those lines above, `nixpkgs-review` threw the following error:
>
> `error: undefined variable 'versionCheckHook'`

You also need to import that.

Full diff (click to expand)
```diff
diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
index 3b245cf82414..a1866f530f54 100644
--- a/pkgs/by-name/cl/cloudquery/package.nix
+++ b/pkgs/by-name/cl/cloudquery/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -35,6 +36,11 @@ buildGoModule rec {
     rm $out/bin/gen
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   meta = {
     description = "Data movement tool to sync data from any source to any destination";
     mainProgram = "cloudquery";
```
See the docs for more information: https://github.com/NixOS/nixpkgs/blob/87c4f4d7ba9e21ff7decf22d6d3a11f8e5cf3b60/doc/hooks/versionCheckHook.section.md
