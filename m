From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Tue, 08 Oct 2024 17:07:33 +0000
Message-ID: <346680.rc1792231580@nixpkgs.nixlore.dev>
In-Reply-To: <346680.rc1792223913@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev> <346680.rc1792223913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#discussion_r1792231580
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6514,18 +6514,7 @@ with pkgs;
> [...]
> -      mozcdic-ut-jawiki
> -      mozcdic-ut-neologd
> -      mozcdic-ut-personal-names
> -      mozcdic-ut-place-names
> -      mozcdic-ut-skk-jisyo
> -      mozcdic-ut-sudachidict
> -    ]; };
> +    inherit mozc mozc-ut;

I think users will generally expect all ibus engines to live inside `pkgs.ibus-engines`, so it's probably fine to have it duplicated there. For example, the docs uses the namespace to generate a list of available engines:

https://github.com/NixOS/nixpkgs/blob/71a33cc7af3a199871b8f04e5f1e991e9ca11267/nixos/modules/i18n/input-method/ibus.nix#L41-L46
