From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazymc: init at 0.2.10
Date: Mon, 30 Oct 2023 14:03:44 +0000
Message-ID: <263005.rc1376276677@nixpkgs.nixlore.dev>
In-Reply-To: <263005.rc1376266754@nixpkgs.nixlore.dev>
References: <263005@nixpkgs.nixlore.dev> <263005.rc1376266754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263005#discussion_r1376276677
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazymc/package.nix b/pkgs/by-name/la/lazymc/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Remote wake-up daemon for minecraft servers";
> +    homepage = "https://github.com/timvisee/lazymc";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ h7x4 dandellion ];
> +    platforms = platforms.unix;

I've been back and forth about this on quite a few PRs now, it would be nice to come to a proper understanding of what's going on with `buildRustPackage`s `meta.platforms`. As I've understood it until now, `buildRustPackage` set all platforms that rust can build to as its default. This includes stuff like web assembly which is (probably) not a target for this particular package. Would you mind having a look at this?

https://github.com/NixOS/nixpkgs/blob/3e8293e8934f5870b2c5be84fe37d5b61deda6af/pkgs/build-support/rust/build-rust-package/default.nix#L153-L168

https://github.com/NixOS/nixpkgs/blob/3e8293e8934f5870b2c5be84fe37d5b61deda6af/pkgs/development/compilers/rust/rustc.nix#L268-L282
