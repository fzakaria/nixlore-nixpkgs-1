From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] restate: 1.1.6 -> 1.2.1
Date: Sat, 15 Mar 2025 18:34:19 +0000
Message-ID: <382395.rc1997208729@nixpkgs.nixlore.dev>
In-Reply-To: <382395.patch.77ae9cec3114@nixpkgs.nixlore.dev>
References: <382395@nixpkgs.nixlore.dev> <382395.patch.77ae9cec3114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382395#discussion_r1997208729
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
> @@ -94,6 +93,12 @@ rustPlatform.buildRustPackage rec {
>    versionCheckProgramArg = [ "--version" ];
>    doInstallCheck = true;
>  
> +  # Disable flaky tests, see: https://github.com/NixOS/nixpkgs/pull/382395#issuecomment-2726541403
> +  checkFlags = [

I think, nextest actually requires passing skip without `=`.
