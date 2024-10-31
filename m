From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbconvert: init at 1.0.4
Date: Thu, 31 Oct 2024 17:55:11 +0000
Message-ID: <350741.rc1824919708@nixpkgs.nixlore.dev>
In-Reply-To: <350741.r2408686609@nixpkgs.nixlore.dev>
References: <350741@nixpkgs.nixlore.dev> <350741.r2408686609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350741#discussion_r1824919708
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/cbconvert/default.nix b/pkgs/applications/graphics/cbconvert/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +      meta = with lib; {
> +        description = "A Comic Book converter";
> +        homepage = "https://github.com/gen2brain/cbconvert";
> +        changelog = "https://github.com/gen2brain/cbconvert/releases/tag/v${version}";
> +        license = with licenses; [ gpl3Only ];
> +        platforms = with platforms; linux ++ darwin ++ windows;
> +        broken = !stdenv.hostPlatform.isLinux;
> +        maintainers = with maintainers; [ jwillikers ];

```suggestion
      meta = {
        description = "A Comic Book converter";
        homepage = "https://github.com/gen2brain/cbconvert";
        changelog = "https://github.com/gen2brain/cbconvert/releases/tag/v${version}";
        license = with lib.licenses; [ gpl3Only ];
        platforms = with lib.platforms; linux ++ darwin ++ windows;
        broken = !stdenv.hostPlatform.isLinux;
        maintainers = with lib.maintainers; [ jwillikers ];
```
