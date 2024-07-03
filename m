From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pocl: init at 6.0
Date: Wed, 03 Jul 2024 18:40:26 +0000
Message-ID: <261736.rc1664605217@nixpkgs.nixlore.dev>
In-Reply-To: <261736.patch.16284101b8e7@nixpkgs.nixlore.dev>
References: <261736@nixpkgs.nixlore.dev> <261736.patch.16284101b8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261736#discussion_r1664605217
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    homepage = "http://portablecl.org";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      jansol
> +      xddxdd
> +    ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +  };

```suggestion
  meta = {
    description = "A portable open source (MIT-licensed) implementation of the OpenCL standard";
    homepage = "http://portablecl.org";
    changelog = "https://github.com/pocl/pocl/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      jansol
      xddxdd
    ];
    platforms = lib.platforms.unix;
  };
```
