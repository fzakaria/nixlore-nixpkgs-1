From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig_0_13.hook: disable progress output
Date: Wed, 24 Jul 2024 19:31:51 +0000
Message-ID: <329565.rc1690326422@nixpkgs.nixlore.dev>
In-Reply-To: <329565.rc1689396702@nixpkgs.nixlore.dev>
References: <329565@nixpkgs.nixlore.dev> <329565.rc1689396702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329565#discussion_r1690326422
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.13/hook.nix b/pkgs/development/compilers/zig/0.13/hook.nix
> @@ -18,6 +18,7 @@ makeSetupHook {
>      zig_default_flags = [
>        "-Dcpu=baseline"
>        "--release=safe"
> +      "--color off" # Turn off progress output

Yeah this progress output is specific to 0.13, it looks like this when running zig build interactively: https://asciinema.org/a/661404, but doesn't print well when building with nix.
