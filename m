From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: don't add kio's KCMs to systemsettings
Date: Sun, 07 Apr 2024 17:16:10 +0000
Message-ID: <300241.rc1555013704@nixpkgs.nixlore.dev>
In-Reply-To: <300241.patch.15f795e391c7@nixpkgs.nixlore.dev>
References: <300241@nixpkgs.nixlore.dev> <300241.patch.15f795e391c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300241#discussion_r1555013704
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kio/default.nix b/pkgs/development/libraries/kde-frameworks/kio/default.nix
> @@ -29,7 +30,11 @@ mkDerivation {
>    separateDebugInfo = true;
>    patches = [
>      ./0001-Remove-impure-smbd-search-path.patch
> - ];
> +  ];
> +  postPatch = lib.optionalString withKcms ''
> +    substituteInPlace src/CMakeLists.txt \

This needs flipping as well.
