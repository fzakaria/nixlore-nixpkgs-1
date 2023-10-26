From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.vod: 1.31 -> 1.32 and patch MAX_CLIPS
Date: Thu, 26 Oct 2023 21:00:24 +0000
Message-ID: <263644.rc1373809889@nixpkgs.nixlore.dev>
In-Reply-To: <263644.patch.f2efd2e9bce5@nixpkgs.nixlore.dev>
References: <263644@nixpkgs.nixlore.dev> <263644.patch.f2efd2e9bce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263644#discussion_r1373809889
X-GitHub-Login: mweinelt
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

I wonder whether we can get away with using `ffmpeg-headless`. That would save more than 200 MB.

```
$ nix path-info -Sh /nix/store/lymwbqc9hmfaknr1n0wlmcrdklfy9g54-ffmpeg-6.0-bin
/nix/store/lymwbqc9hmfaknr1n0wlmcrdklfy9g54-ffmpeg-6.0-bin	621.9M
$ nix path-info -Sh /nix/store/fxg8v7zfq6fan7fnmgsixlpizalqdrsw-ffmpeg-headless-6.0-bin
/nix/store/fxg8v7zfq6fan7fnmgsixlpizalqdrsw-ffmpeg-headless-6.0-bin	408.1M
```
