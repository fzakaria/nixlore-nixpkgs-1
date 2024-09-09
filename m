From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: package from source
Date: Mon, 09 Sep 2024 21:11:18 +0000
Message-ID: <340829.rc1750939410@nixpkgs.nixlore.dev>
In-Reply-To: <340829.rc1750816640@nixpkgs.nixlore.dev>
References: <340829@nixpkgs.nixlore.dev> <340829.rc1750816640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340829#discussion_r1750939410
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad-vpn/default.nix b/pkgs/applications/networking/mullvad-vpn/default.nix
> @@ -1,145 +1,81 @@
> [...]
> -    platforms = [ "x86_64-linux" "aarch64-linux" ];
> -    maintainers = with maintainers; [ Br1ght0ne ymarkus ataraxiasjel ];
> +    changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.gpl3Only;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

The `mullvad` derivation cannot be built with darwin, due to a dependency.

If we could, however, we should probably use `electron.meta.platforms` instead, since that's much more limited (just 4 platforms).
