From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinact: ignore pre-release versions in updateScript
Date: Thu, 05 Jun 2025 17:17:23 +0000
Message-ID: <399436.rc2129426471@nixpkgs.nixlore.dev>
In-Reply-To: <399436.patch.a2219e5559ab@nixpkgs.nixlore.dev>
References: <399436@nixpkgs.nixlore.dev> <399436.patch.a2219e5559ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399436#discussion_r2129426471
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
> @@ -34,7 +34,11 @@ buildGoModule {
>    versionCheckProgramArg = "version";
>  
>    passthru = {
> -    updateScript = nix-update-script { };
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--version-regex=^v([\\d\\.]+)$"

If i read this right, i requires the tag to end with `.`?
