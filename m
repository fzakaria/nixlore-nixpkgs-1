From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 10 Jan 2025 14:27:01 +0000
Message-ID: <287852.rc1910449939@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1910449939
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/factor-packages.nix b/pkgs/top-level/factor-packages.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +let
> +  inside =
> +    self:
> +    let
> +      callPackage = pkgs.newScope self;
> +    in
> +    {

Recursing into `factorPackags` benefits package searching and CI testing.

```suggestion
    lib.recurseIntoAttrs {
```
