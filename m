From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drupal: init at 11.1.7, nixos/drupal: init
Date: Thu, 15 May 2025 15:33:34 +0000
Message-ID: <407034.rc2091469811@nixpkgs.nixlore.dev>
In-Reply-To: <407034.rc2090232590@nixpkgs.nixlore.dev>
References: <407034@nixpkgs.nixlore.dev> <407034.rc2090232590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407034#discussion_r2091469811
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "drupal";
> +    tag = finalAttrs.version;
> +    hash = "sha256-jf28r44VDP9MzShoJMFD+6xSUcKBRGYJ1/ruQ3nGTRE=";
> +  };
> +
> +  vendorHash = "sha256-LUZTf/Zn8p+V2K1LjhvrgaGBiTcSmGRsG1t9vXUcbeY=";
> +  composerNoPlugins = false;
> +

Thanks for catching this. I've made the requisite updates like so 

``` nix
  passthru = {
    tests = {
      inherit (nixosTests) drupal;
    };
  };
```

I tried following the pattern established by similar software, and it seems to do the the trick.
