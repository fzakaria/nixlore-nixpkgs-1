From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpp: init at 24.06
Date: Fri, 11 Oct 2024 21:19:33 +0000
Message-ID: <346281.rc1797431923@nixpkgs.nixlore.dev>
In-Reply-To: <346281.rc1797344296@nixpkgs.nixlore.dev>
References: <346281@nixpkgs.nixlore.dev> <346281.rc1797344296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346281#discussion_r1797431923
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

To be completely honest, I pretty much blindly copied this part from [the first PR](https://github.com/NixOS/nixpkgs/blob/eaf95021d2e6beab6f3dfab4fa83031f888e0010/pkgs/servers/vpp/default.nix#L34-L39) to get around a `libxdp.a library not found` error, so until now I haven't looked into why it's necessary, but now that I'm looking into I agree. I'll make another PR, then update VPP once it's merged.
