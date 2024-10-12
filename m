From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpp: init at 24.06
Date: Sat, 12 Oct 2024 14:44:35 +0000
Message-ID: <346281.rc1797713111@nixpkgs.nixlore.dev>
In-Reply-To: <346281.rc1797344296@nixpkgs.nixlore.dev>
References: <346281@nixpkgs.nixlore.dev> <346281.rc1797344296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346281#discussion_r1797713111
X-GitHub-Login: markuskowa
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

I meant: just remove the nuke-refs line here. That is sufficient for now.

There is no need to modify xdp-tools globally. We should not build static libs unless explicitly requested.
