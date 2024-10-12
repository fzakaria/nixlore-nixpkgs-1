From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpp: init at 24.06
Date: Sat, 12 Oct 2024 12:49:52 +0000
Message-ID: <346281.rc1797697084@nixpkgs.nixlore.dev>
In-Reply-To: <346281.rc1797344296@nixpkgs.nixlore.dev>
References: <346281@nixpkgs.nixlore.dev> <346281.rc1797344296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346281#discussion_r1797697084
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

I just checked. That line is not needed anymore. `xdp-tools.lib` does not have any references to `glibc.dev`
