From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zephyr-sdk: init at 0.16.5-1
Date: Mon, 18 Nov 2024 13:48:02 +0000
Message-ID: <294092.rc1846620155@nixpkgs.nixlore.dev>
In-Reply-To: <294092.patch.2b6c33b5ee73@nixpkgs.nixlore.dev>
References: <294092@nixpkgs.nixlore.dev> <294092.patch.2b6c33b5ee73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294092#discussion_r1846620155
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zephyr-sdk/package.nix b/pkgs/by-name/ze/zephyr-sdk/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +, fetchurl
> +, python3
> +, autoPatchelfHook
> +, callPackage
> +}:
> +
> +let
> +  srcjson = builtins.fromJSON (builtins.readFile ./src.json);

```suggestion
  srcjson = lib.importJSON (builtins.readFile ./src.json);
```
