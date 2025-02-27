From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fish: add functions setting
Date: Thu, 27 Feb 2025 21:56:20 +0000
Message-ID: <377595.rc1974391548@nixpkgs.nixlore.dev>
In-Reply-To: <377595.patch.7a0016b1035e@nixpkgs.nixlore.dev>
References: <377595@nixpkgs.nixlore.dev> <377595.patch.7a0016b1035e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377595#discussion_r1974391548
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -38,6 +38,127 @@ let
> [...]
> +      nativeBuildInputs = [ cfg.package ];
> +      inherit text;
> +      passAsFile = [ "text" ];
> +    } "env HOME=$(mktemp -d) fish_indent < $textPath > $out";
> +
> +  functionModule = lib.types.submodule {
> +    options = {
> +      body = lib.mkOption {

I'm not sure about this syntax. It departs a bit too much from regular fish syntax, and will need to be updated every time Fish changes the function syntax. I'd appreciate something simpler that allows you to write the entire function, and the module only intelligently creates a file for that function instead of dumping it into the fish configuration.
