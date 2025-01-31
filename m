From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-term: Remove wrapped LD_LIBRARY_PATH and prefer --substitute-fail
Date: Fri, 31 Jan 2025 19:10:39 +0000
Message-ID: <378300.rc1937792466@nixpkgs.nixlore.dev>
In-Reply-To: <378300.patch.67126870af42@nixpkgs.nixlore.dev>
References: <378300@nixpkgs.nixlore.dev> <378300.patch.67126870af42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378300#discussion_r1937792466
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
> @@ -78,19 +78,9 @@ rustPlatform.buildRustPackage rec {
>      "-Wl,--pop-state"
>    ];
>  
> -  # LD_LIBRARY_PATH can be removed once tiny-xlib is bumped above 0.2.2
>    postInstall = ''
>      wrapProgram "$out/bin/cosmic-term" \
>        --suffix XDG_DATA_DIRS : "${cosmic-icons}/share" \

```suggestion
      --suffix XDG_DATA_DIRS : "${cosmic-icons}/share"
```
