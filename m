From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lug-helper: init at 2.18
Date: Sun, 18 Aug 2024 16:27:43 +0000
Message-ID: <331526.rc1721013091@nixpkgs.nixlore.dev>
In-Reply-To: <331526.patch.1a3888a088a0@nixpkgs.nixlore.dev>
References: <331526@nixpkgs.nixlore.dev> <331526.patch.1a3888a088a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331526#discussion_r1721013091
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lug-helper/package.nix b/pkgs/by-name/lu/lug-helper/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "lug-helper";
> +      exec = "lug-helper";
> +      icon = "lug-helper";

```suggestion
      icon = "lug-logo";
```
Upstream uses `lug-logo` instead of the executable name so we should change this to avoid breaking https://github.com/starcitizen-lug/lug-helper/blob/a27a90dea554427b2e5d551f27341ccdf1c6372b/lug-helper.sh#L159-L160
