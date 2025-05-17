From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: use cargo-tauri.hook, refactor
Date: Sat, 17 May 2025 02:38:40 +0000
Message-ID: <407062.rc2093845045@nixpkgs.nixlore.dev>
In-Reply-To: <407062.rc2093841604@nixpkgs.nixlore.dev>
References: <407062@nixpkgs.nixlore.dev> <407062.rc2093841604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407062#discussion_r2093845045
X-GitHub-Login: Bot-wxt1221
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

@TomaSajt 

I mean that we exactlly doesn't need it.

The alpha just mean git.

https://github.com/MetaCubeX/mihomo/releases/tag/Prerelease-Alpha

https://github.com/clash-verge-rev/clash-verge-rev/blob/4d56a5cd8c30b4aaaafc5400ca809d1fca45a639/scripts/check.mjs#L59

![图片](https://github.com/user-attachments/assets/52d40521-c6ca-4568-9551-b6c92981605e)

It provide the function to update it so that user can keep the alpha kernel in time. However, nix suppose that app shouldn't edit itself.
