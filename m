From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peruse: 1.2.20200208 -> 1.80
Date: Wed, 03 Jan 2024 11:24:56 +0000
Message-ID: <278151.rc1440342775@nixpkgs.nixlore.dev>
In-Reply-To: <278151.patch.973de8dd9911@nixpkgs.nixlore.dev>
References: <278151@nixpkgs.nixlore.dev> <278151.patch.973de8dd9911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278151#discussion_r1440342775
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/peruse/default.nix b/pkgs/tools/misc/peruse/default.nix
> @@ -57,5 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ peterhoeg ];
>      mainProgram = "peruse";
> +    platforms = platforms.linux;

Thanks for this. How about this instead:

```
inherit (kirigami2.meta) platforms;
```

It presumably works wherever kirigami does.
