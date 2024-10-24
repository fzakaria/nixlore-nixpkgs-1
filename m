From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Thu, 24 Oct 2024 06:16:10 +0000
Message-ID: <333837.rc1814327976@nixpkgs.nixlore.dev>
In-Reply-To: <333837.r2391396945@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev> <333837.r2391396945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#discussion_r1814327976
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu-rs-full/package.nix b/pkgs/by-name/dm/dmenu-rs-full/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  meta = with lib; {
> +    description = "A pixel perfect port of dmenu, rewritten in Rust with extensive plugin support (plugins enabled)";
> +    homepage = "https://github.com/Shizcow/dmenu-rs";
> +    license = with licenses; [ gpl3Only ];
> +    maintainers = with maintainers; [ benjaminedwardwebb ];
> +    platforms = platforms.linux;
> +    broken = (stdenv.isLinux && stdenv.isAarch64);
> +  };

```suggestion
  meta = {
    description = "A pixel perfect port of dmenu, rewritten in Rust with extensive plugin support (plugins enabled)";
    homepage = "https://github.com/Shizcow/dmenu-rs";
    license = with lib.licenses; [ gpl3Only ];
    maintainers = with lib.maintainers; [ benjaminedwardwebb ];
    platforms = lib.platforms.linux;
    broken = (stdenv.isLinux && stdenv.isAarch64);
  };
```
