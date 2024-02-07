From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2023.10.0 -> 2024.1.5
Date: Wed, 07 Feb 2024 19:09:09 +0000
Message-ID: <286467.rc1481957477@nixpkgs.nixlore.dev>
In-Reply-To: <286467.patch.f13a5874518b@nixpkgs.nixlore.dev>
References: <286467@nixpkgs.nixlore.dev> <286467.patch.f13a5874518b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286467#discussion_r1481957477
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4701,8 +4701,19 @@ with pkgs;
> [...]
>    cloudflared = callPackage ../applications/networking/cloudflared {
> -    # https://github.com/cloudflare/cloudflared/issues/1054
> -    buildGoModule = buildGo120Module;
> +    # https://github.com/cloudflare/cloudflared/issues/1151#issuecomment-1888819250
> +    buildGoModule = buildGoModule.override {
> +      go = go.overrideAttrs {
> +        pname = "cloudflare-go";
> +        version = "unstable-2023-12-06";

version must start with a number

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
