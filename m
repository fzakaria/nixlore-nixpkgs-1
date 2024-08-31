From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Sat, 31 Aug 2024 14:24:59 +0000
Message-ID: <332733.rc1739728725@nixpkgs.nixlore.dev>
In-Reply-To: <332733.rc1739726731@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev> <332733.rc1739726731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#discussion_r1739728725
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -1,29 +1,40 @@
> [...]
> +    aarch64-linux = fetchurl {
> +      url = "https://github.com/msojocs/bilibili-linux/releases/download/v${version}/io.github.msojocs.bilibili_${version}_arm64.deb";
> +      hash = "sha256-UaGI4BLhfoYluZpARsj+I0iEmFXYYNfl4JWhBWOOip0=";
> +    };
>    };
> -
> +  src =
> +    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

That's what nixfmt do. We pass the nixfmt-check.
