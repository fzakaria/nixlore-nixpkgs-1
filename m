From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Wed, 25 Sep 2024 15:07:41 +0000
Message-ID: <331011.rc1775421710@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1774765163@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1774765163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1775421710
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/bootstrap.nix b/pkgs/development/compilers/zig/bootstrap.nix
> @@ -0,0 +1,44 @@
> [...]
> +      if targetPlatform.isDarwin then "macos" else targetPlatform.parsed.kernel.name
> +    }-${targetPlatform.parsed.cpu.name}";
> +  in
> +  {
> +    pname = "zig-bootstrap";
> +    inherit version;
> +
> +    bootstrap = builtins.fetchTarball {

I think it needs to be a bit more worked out than this before it goes in, because it's difficult to evaluate currently whether this is actually a positive change.  If we're adding a new package set in a way that's different from how we'd normally do it (get it working with cross first, cross compile the bootstrap binaries, then upload them to tarballs.nixos.org), that needs to be justified.
