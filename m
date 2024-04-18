From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: set meta.mainProgram
Date: Thu, 18 Apr 2024 09:09:59 +0000
Message-ID: <291577.rc1570327605@nixpkgs.nixlore.dev>
In-Reply-To: <291577.rc1570144056@nixpkgs.nixlore.dev>
References: <291577@nixpkgs.nixlore.dev> <291577.rc1570144056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291577#discussion_r1570327605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimage-run/default.nix b/pkgs/tools/package-management/appimage-run/default.nix
> @@ -14,7 +20,7 @@ let
>      mimeTypes = ["application/vnd.appimage" "application/x-iso9660-appimage"];
>      categories = ["PackageManager" "Utility"];
>    };
> -in buildFHSEnv (fhsArgs // {
> +in buildFHSEnv (lib.recursiveUpdate fhsArgs {

Just in case it is set in the future, we don't want to accidentally overwrite it here, so we are avoiding potential future errors.
