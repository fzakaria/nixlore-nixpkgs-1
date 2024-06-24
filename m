From: "Panky-codes" <Panky-codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmctl: init at v0.99-unstable-2024-05-14
Date: Mon, 24 Jun 2024 08:39:59 +0000
Message-ID: <321521.rc1650587500@nixpkgs.nixlore.dev>
In-Reply-To: <321521.rc1650488073@nixpkgs.nixlore.dev>
References: <321521@nixpkgs.nixlore.dev> <321521.rc1650488073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321521#discussion_r1650587500
X-GitHub-Login: Panky-codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmctl/package.nix b/pkgs/by-name/vm/vmctl/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp vmctl $out/bin
> +    cp -r cmd $out/bin
> +    cp -r common $out/bin
> +    cp -r contrib $out/bin
> +    cp -r lib $out/bin

In the code, we get BASEDIR and use "${BASEDIR}" subsequently. I was thinking of using substituteInPlace to replace "${BASEDIR}" with ".." . I think dollar symbol is confusing nix. How do we get subsitituteInPlace to replace the whole `${BASEDIR}` with `..`? Probably a noob question.
