From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.vod: 1.31 -> 1.32 and patch MAX_CLIPS
Date: Thu, 26 Oct 2023 21:40:15 +0000
Message-ID: <263644.rc1373844442@nixpkgs.nixlore.dev>
In-Reply-To: <263644.rc1373809889@nixpkgs.nixlore.dev>
References: <263644@nixpkgs.nixlore.dev> <263644.rc1373809889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263644#discussion_r1373844442
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -985,8 +985,12 @@ let self = {
> [...]
> +      hash = "sha256-ZpG0oj60D3o7/7uyE8AybCiOtncVe1Jnjaz22sIFypk=";
> +      postFetch = ''
> +        substituteInPlace $out/vod/media_set.h \
> +          --replace "MAX_CLIPS (128)" "MAX_CLIPS (1024)"
> +      '';
>      };
>  
>      inputs = [ ffmpeg fdk_aac openssl libxml2 libiconv ];

It at least it compiles without errors when using ffmpeg-headless. Currently deploying the new vod module to my server to check if it works 🤞🏻
