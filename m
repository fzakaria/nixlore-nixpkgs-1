From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyjj: init at 0.3.1
Date: Wed, 21 Aug 2024 18:36:50 +0000
Message-ID: <335980.rc1725544188@nixpkgs.nixlore.dev>
In-Reply-To: <335980.rc1725530746@nixpkgs.nixlore.dev>
References: <335980@nixpkgs.nixlore.dev> <335980.rc1725530746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335980#discussion_r1725544188
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyjj/package.nix b/pkgs/by-name/la/lazyjj/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  cargoHash = "sha256-TAq9FufGsNVsmqCE41REltYRSSLihWJwTMoj0bTxdFc=";
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/lazyjj \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          binutils-unwrapped

I wasn't sure why the package I started from as a template included it, and it was also git-adjacent tool so I kept it here and noted it in the PR. Thanks for noting; didn't occur to me that I could rely on the test. I've removed it.
