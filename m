From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Thu, 16 May 2024 08:36:28 +0000
Message-ID: <295447.rc1602877893@nixpkgs.nixlore.dev>
In-Reply-To: <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1602877893
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -17,12 +17,15 @@ appimageTools.wrapAppImage rec {
>      # Workaround for https://github.com/Dygmalab/Bazecor/issues/370
>      postExtract = ''
>        substituteInPlace \
> -        $out/usr/lib/bazecor/resources/app/.webpack/main/index.js \
> -        --replace \
> +        $out/usr/lib/${pname}/resources/app/.webpack/main/index.js \

```suggestion
        $out/usr/lib/bazecor/resources/app/.webpack/main/index.js \
```

Don't reference `pname` everywhere. It's of no use.
