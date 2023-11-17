From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: add a compiler wrapper
Date: Fri, 17 Nov 2023 20:07:44 +0000
Message-ID: <267876.rc1397833681@nixpkgs.nixlore.dev>
In-Reply-To: <267876.rc1396308200@nixpkgs.nixlore.dev>
References: <267876@nixpkgs.nixlore.dev> <267876.rc1396308200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267876#discussion_r1397833681
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    description = "${rustc.meta.description} (wrapper script)";
> +    priority = 10;
> +  };
> +} ''
> +  mkdir -p $out/bin
> +  ln -s ${rustc}/bin/* $out/bin
> +  rm $out/bin/rustc
> +  substituteAll ${./rustc-wrapper.sh} $out/bin/rustc

I'm a bit worried about a big shell script interpolated inside a Nix file with various conditional bits being harder to read, but I could be convinced.  I'm also nervous about it being _too_ easy to add conditionals.  Often they're unnecessary and are just hacks to skip rebuilds that then never get cleaned up.  @Ericson2314 wdyt?
