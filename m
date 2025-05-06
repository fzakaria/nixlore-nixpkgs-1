From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] doas-keepenv: init at 1.0
Date: Tue, 06 May 2025 18:14:24 +0000
Message-ID: <404690.rc2076018769@nixpkgs.nixlore.dev>
In-Reply-To: <404690.patch.ee49807cea2a@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev> <404690.patch.ee49807cea2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690#discussion_r2076018769
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    install -Dm644 LICENSE $out/share/licenses/doas-keepenv
> +    install -Dm644 README.md $out/share/doc/doas-keepenv
> +    wrapProgram $out/bin/doas-keepenv --prefix PATH : ${
> +      lib.makeBinPath [
> +        coreutils
> +      ]
> +    }
> +    # don't add doas to path, 'cause we need the wrapper to funtion

You must add it, or else where will doas-keepenv find it? The other option is to patch the script with `substituteInPlace`
