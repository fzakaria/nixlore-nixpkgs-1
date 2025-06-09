From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dn42-cacert: init at 0-unstable-2016-01-16
Date: Mon, 09 Jun 2025 06:22:37 +0000
Message-ID: <415051.rc2135106408@nixpkgs.nixlore.dev>
In-Reply-To: <415051.rc2134823968@nixpkgs.nixlore.dev>
References: <415051@nixpkgs.nixlore.dev> <415051.rc2134823968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415051#discussion_r2135106408
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -40,7 +40,7 @@ in
>      security.pki.certificateFiles = lib.mkOption {
>        type = lib.types.listOf lib.types.path;
>        default = [ ];
> -      example = lib.literalExpression ''[ "''${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt" ]'';
> +      example = lib.literalExpression ''[ "''${pkgs.dn42-cacert}/etc/ssl/certs/dn42-ca.crt" ]'';

> DN42 people will know, for everyone else changing this example makes no sense.

The original example is not a good example, `pkgs.cacert` does not need to appear in `security.pki.certificateFiles`, instead, `certificateFiles` will eventually override the input of `pkgs.cacert` to build the final `caBundle`. Replacing the example with DN42 will both remind users that we are now packaging DN42's root certificates and eliminate the confusion in the previous example.

If necessary, we should also modify the description later to better document this behavior.

Plus, do you think we should support using a user-defined root certificate set that does not include `pkgs.cacert` at all?
