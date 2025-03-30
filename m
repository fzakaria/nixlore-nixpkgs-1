From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.compiler-rt: refactor
Date: Sun, 30 Mar 2025 13:33:17 +0000
Message-ID: <394539.rc2020159684@nixpkgs.nixlore.dev>
In-Reply-To: <394539.rc2020106019@nixpkgs.nixlore.dev>
References: <394539@nixpkgs.nixlore.dev> <394539.rc2020106019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394539#discussion_r2020159684
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -144,7 +144,7 @@ rec {
>      (mkDerivationSuper args).overrideAttrs (prevAttrs:
>        if prevAttrs ? env.NIX_CFLAGS_LINK then {
>          env = prevAttrs.env // {
> -          NIX_CFLAGS_LINK = toString args.env.NIX_CFLAGS_LINK
> +          NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "")

Yeah, for whatever reason eval broke with the `env` changes (https://github.com/NixOS/nixpkgs/actions/runs/14153537068/job/39649820273). I've pushed it behind.
