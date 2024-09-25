From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Wed, 25 Sep 2024 14:53:38 +0000
Message-ID: <331011.rc1775396863@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1774765163@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1774765163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1775396863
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

In that case, wouldn't it make more sense to build our own bootstrap binaries in the normal way, rather than downloading a binary from elsewhere?
