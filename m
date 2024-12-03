From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Tue, 03 Dec 2024 12:40:28 +0000
Message-ID: <335647.rc1867656072@nixpkgs.nixlore.dev>
In-Reply-To: <335647.patch.8d0fd7394626@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev> <335647.patch.8d0fd7394626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#discussion_r1867656072
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -36,23 +32,23 @@ in
> [...]
> -      example = literalExpression ''[ "''${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt" ]'';
> +      example = lib.literalExpression ''[ "''${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt" ]'';
>        description = ''
>          A list of files containing trusted root certificates in PEM
>          format. These are concatenated to form
>          {file}`/etc/ssl/certs/ca-certificates.crt`, which is
> -        used by many programs that use OpenSSL, such as
> +        used by mlib.any programs that use OpenSSL, such as

revert
