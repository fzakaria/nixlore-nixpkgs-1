From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netfetch: init at 5.2.10
Date: Mon, 02 Sep 2024 13:26:12 +0000
Message-ID: <338698.rc1740925698@nixpkgs.nixlore.dev>
In-Reply-To: <338698.patch.c3b6ef74172e@nixpkgs.nixlore.dev>
References: <338698@nixpkgs.nixlore.dev> <338698.patch.c3b6ef74172e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338698#discussion_r1740925698
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netfetch/package.nix b/pkgs/by-name/ne/netfetch/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  stdenv,
> +}:
> +let
> +  version = "5.2.10";
> +in
> +buildGoModule {
> +  pname = "netfetch";
> +  inherit version;

```suggestion
let
  version = "5.2.10";
in
buildGoModule rec{
  pname = "netfetch";
  version = "5.2.10";
```

`finalAttrs` is always the better choice. However, it's not necessary to avoid `rec` if `finalAttrs` won't work.
