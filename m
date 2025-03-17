From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edirect: init at 23.6.20250307
Date: Mon, 17 Mar 2025 18:20:10 +0000
Message-ID: <390723.rc1999376357@nixpkgs.nixlore.dev>
In-Reply-To: <390723.patch.66ee88f1d31d@nixpkgs.nixlore.dev>
References: <390723@nixpkgs.nixlore.dev> <390723.patch.66ee88f1d31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390723#discussion_r1999376357
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edirect/package.nix b/pkgs/by-name/ed/edirect/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +      "CYGWIN_NT"
> +    else
> +      "Linux";
> +  # for macOS, alternative platform settings required
> +  altPlatform = if stdenv.isDarwin then if stdenv.isAarch64 then "Darwin" else "Silicon" else "";
> +  unpackPhase = ''
> +    tar xzf $src
> +    cd edirect

Can this moved to `preBuild` or `preConfigure` to avoid changing the `unpackPhase`?
