From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] common-updater-scripts: add allowedVersions parameter
Date: Tue, 25 Jun 2024 18:16:30 +0000
Message-ID: <322284.rc1653318929@nixpkgs.nixlore.dev>
In-Reply-To: <322284.patch.b639a50d1573@nixpkgs.nixlore.dev>
References: <322284@nixpkgs.nixlore.dev> <322284.patch.b639a50d1573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322284#discussion_r1653318929
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/generic-updater.nix b/pkgs/common-updater/generic-updater.nix
> @@ -52,7 +54,7 @@ let
> 
>      function version_is_ignored() {
>        local tag="$1"
> -      [ -n "$ignored_versions" ] && ${grep} -E "$ignored_versions" <<< "$tag"
> +      [ -n "$ignored_versions" ] && ${grep} -E -e "$ignored_versions" <<< "$tag"

Presumably, this is to “protect a pattern beginning with “-””?
