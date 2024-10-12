From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpp: init at 24.06
Date: Sat, 12 Oct 2024 14:58:44 +0000
Message-ID: <346281.rc1797715335@nixpkgs.nixlore.dev>
In-Reply-To: <346281.rc1797344296@nixpkgs.nixlore.dev>
References: <346281@nixpkgs.nixlore.dev> <346281.rc1797344296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346281#discussion_r1797715335
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +      "-DBUILD_SHARED_LIBS:BOOL=false"
> +    ];
> +  });
> +
> +  xdp-tools' = xdp-tools.overrideAttrs (old: {
> +    postInstall = ''
> +      # Drop unfortunate references to glibc.dev/include at least from $lib
> +      nuke-refs "$lib"/lib/bpf/*.o

I think it would be beneficial to make xdp-tools build static libs if requested with `dontDisableStatic = true` (like SDL2 does) instead of having to completely overwrite its `postInstall`. Either way, the change in VPP is implemented, so I think it'd be best to leave this topic be for now and have this discussion in the future PR I'll create.
