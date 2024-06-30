From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dep-tree: init at 0.20.3
Date: Sun, 30 Jun 2024 02:20:47 +0000
Message-ID: <319146.rc1660054833@nixpkgs.nixlore.dev>
In-Reply-To: <319146.patch.4d8ba53242c8@nixpkgs.nixlore.dev>
References: <319146@nixpkgs.nixlore.dev> <319146.patch.4d8ba53242c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319146#discussion_r1660054833
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dep-tree/package.nix b/pkgs/by-name/de/dep-tree/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +in
> +buildGoModule (let
> +  testFarm = linkFarm "dep-tree_testDeps-farm"
> +    (builtins.attrValues
> +      (builtins.mapAttrs (name: value: { name = name; path = value; }) testDeps));
> +in rec {
> +  pname = "dep-tree";
> +  version = "0.20.3";

```suggestion
    pname = "dep-tree";
    version = "0.20.3";
  in {
    inherit pname version;
```
