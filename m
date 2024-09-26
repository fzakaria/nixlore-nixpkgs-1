From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Thu, 26 Sep 2024 02:46:53 +0000
Message-ID: <331011.rc1776252808@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1774765163@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1774765163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1776252808
X-GitHub-Login: RossComputerGuy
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

Hmm, so we drop the bootstrap stuff and save it for a later PR?
