From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krep: init at 0.3.4
Date: Wed, 26 Mar 2025 10:13:44 +0000
Message-ID: <392965.rc2013805389@nixpkgs.nixlore.dev>
In-Reply-To: <392965.patch.972cbe56cbca@nixpkgs.nixlore.dev>
References: <392965@nixpkgs.nixlore.dev> <392965.patch.972cbe56cbca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392965#discussion_r2013805389
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krep/package.nix b/pkgs/by-name/kr/krep/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  buildPhase = ''
> +    ENABLE_ARCH_DETECTION=0 make
> +  '';
> +
> +  installPhase = ''
> +    make install PREFIX=$out

Probably you could add this to the makeFlags too, and omit the installPhase.
