From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Sun, 27 Oct 2024 21:22:23 +0000
Message-ID: <333837.rc1818184927@nixpkgs.nixlore.dev>
In-Reply-To: <333837.patch.79dd55af660f@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev> <333837.patch.79dd55af660f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#discussion_r1818184927
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu-rs/package.nix b/pkgs/by-name/dm/dmenu-rs/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    description =
> +      "Pixel perfect port of dmenu, rewritten in Rust with extensive plugin support"
> +      + lib.optionalString enablePlugins ", with all upstream plugins enabled";
> +    homepage = "https://github.com/Shizcow/dmenu-rs";
> +    license = with lib.licenses; [ gpl3Only ];
> +    maintainers = with lib.maintainers; [ benjaminedwardwebb ];
> +    platforms = lib.platforms.linux;
> +    broken = (stdenv.isLinux && stdenv.isAarch64);

```suggestion
    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
```
