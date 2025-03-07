From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: gitUpdater -> nix-update-script
Date: Fri, 07 Mar 2025 16:42:36 +0000
Message-ID: <387937.rc1985378754@nixpkgs.nixlore.dev>
In-Reply-To: <387937.rc1985377814@nixpkgs.nixlore.dev>
References: <387937@nixpkgs.nixlore.dev> <387937.rc1985377814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387937#discussion_r1985378754
X-GitHub-Login: niklaskorz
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

![grafik](https://github.com/user-attachments/assets/3856b720-ff52-4226-a64c-d00027868d44)

vs

![grafik](https://github.com/user-attachments/assets/418371dc-e90e-4901-86be-929331166b38)

(these are all real tags occuring on the Zed repository)
