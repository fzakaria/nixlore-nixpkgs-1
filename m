From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: use cargo-tauri.hook, refactor
Date: Sat, 17 May 2025 02:54:35 +0000
Message-ID: <407062.rc2093849593@nixpkgs.nixlore.dev>
In-Reply-To: <407062.rc2093841604@nixpkgs.nixlore.dev>
References: <407062@nixpkgs.nixlore.dev> <407062.rc2093841604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407062#discussion_r2093849593
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
> @@ -2,35 +2,52 @@
> [...]
> +  };
> +
>    env = {
>      OPENSSL_NO_VENDOR = 1;
>    };
>  
>    postPatch = ''
> +    # we disable the option to try to use verge-mihomo-alpha because currently we don't bundle it with the app

Okay so, would you be okay with this?
"We disable the option to try to use the bleeding-edge version of mihomo. If you need a newer version, you can override the `mihomo` input of the wrapped package."
