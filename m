From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bat: init bat module
Date: Tue, 12 Nov 2024 20:26:11 +0000
Message-ID: <350079.rc1838728641@nixpkgs.nixlore.dev>
In-Reply-To: <350079.rc1838567385@nixpkgs.nixlore.dev>
References: <350079@nixpkgs.nixlore.dev> <350079.rc1838567385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350079#discussion_r1838728641
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bat.nix b/nixos/modules/programs/bat.nix
> @@ -0,0 +1,59 @@
> [...]
> +  cfg = config.programs.bat;
> +in
> +{
> +  options.programs.bat = {
> +    enable = mkEnableOption "`bat`, a {manpage}`cat(1)` clone with wings";
> +    package = mkPackageOption pkgs "bat" { };
> +    enableExtras = mkEnableOption "`bat`'s extra scripts and utilities";
> +    # TODO: Somehow turn this into a structured submodule per RFC 0042.

My apologies, I'm not sure I understand the review. Do you mean turning the `extraConfig` into a list? (as opposed to an attrset) or the `enableExtras` option into a list of derivations?
