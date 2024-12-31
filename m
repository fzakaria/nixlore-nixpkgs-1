From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexyl: 0.15.0 -> 0.16.0
Date: Tue, 31 Dec 2024 09:36:26 +0000
Message-ID: <368561.rc1900014343@nixpkgs.nixlore.dev>
In-Reply-To: <368561.patch.b3b8557fa095@nixpkgs.nixlore.dev>
References: <368561@nixpkgs.nixlore.dev> <368561.patch.b3b8557fa095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368561#discussion_r1900014343
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexyl/package.nix b/pkgs/by-name/he/hexyl/package.nix
> @@ -26,7 +31,7 @@ rustPlatform.buildRustPackage rec {
>        characters and non-ASCII).
>      '';
>      homepage = "https://github.com/sharkdp/hexyl";
> -    changelog = "https://github.com/sharkdp/hexyl/blob/v${version}/CHANGELOG.md";
> +    changelog = "https://github.com/sharkdp/hexyl/blob/${src.tag}/CHANGELOG.md";

We still prefer using `version` and not relying on `src` attributes here. It can hinder overrides by breaking evaluation.
