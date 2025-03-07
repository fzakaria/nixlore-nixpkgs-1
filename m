From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: gitUpdater -> nix-update-script
Date: Fri, 07 Mar 2025 16:44:29 +0000
Message-ID: <387937.rc1985381017@nixpkgs.nixlore.dev>
In-Reply-To: <387937.rc1985377814@nixpkgs.nixlore.dev>
References: <387937@nixpkgs.nixlore.dev> <387937.rc1985377814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387937#discussion_r1985381017
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -301,13 +301,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    passthru = {
> -    updateScript = gitUpdater {
> -      rev-prefix = "v";
> -      ignoredVersions = "(*-pre|0.999999.0|0.9999-temporary)";
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--version-regex"
> +        "(?!.*(?:-pre|0\.999999\.0|0\.9999-temporary)$)(.+)"

Done
