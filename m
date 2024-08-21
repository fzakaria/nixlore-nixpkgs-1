From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyjj: init at 0.3.1
Date: Wed, 21 Aug 2024 18:24:35 +0000
Message-ID: <335980.rc1725530746@nixpkgs.nixlore.dev>
In-Reply-To: <335980.patch.c6dccbcd780b@nixpkgs.nixlore.dev>
References: <335980@nixpkgs.nixlore.dev> <335980.patch.c6dccbcd780b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335980#discussion_r1725530746
X-GitHub-Login: emilazy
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

This seems really wrong to me; why would a VCS UI need to run `objdump` at runtime? Do the tests fail if you remove this from `nativeCheckInputs`?
