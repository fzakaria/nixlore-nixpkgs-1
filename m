From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dovecot: add support for sieve extensions, in particular imapsieve and pipe
Date: Sun, 14 Jan 2024 20:27:15 +0000
Message-ID: <275031.rc1451797871@nixpkgs.nixlore.dev>
In-Reply-To: <275031.rc1451792854@nixpkgs.nixlore.dev>
References: <275031@nixpkgs.nixlore.dev> <275031.rc1451792854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275031#discussion_r1451797871
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -113,6 +116,36 @@ let
> [...]
> +              ++ optional (el.after != null) "imapsieve_mailbox${toString idx}_after = file:${stateDir}/imapsieve/after/${baseNameOf el.after}"
> +          )
> +          cfg.imapsieve.mailbox))
> +      }
> +    '')
> +    (optionalString (cfg.sieve.pipeBins != []) ''
> +        sieve_pipe_bin_dir = ${pkgs.linkFarm "sieve-pipe-bins" (map (el: {
> +          name = builtins.unsafeDiscardStringContext (baseNameOf el);

It throws an error otherwise:

```
nix-repl> :b pkgs.linkFarm "" [{name = baseNameOf "${pkgs.hello}/bin/hello"; path = "${pkgs.hello}/bin/hello"; }]
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'unknown'
         whose name attribute is located at /nix/store/pxrbv0333qdhhizkvhl01xl6h6d47v75-source/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'buildCommand' of derivation 'unknown'

         at /nix/store/pxrbv0333qdhhizkvhl01xl6h6d47v75-source/pkgs/build-support/trivial-builders/default.nix:87:14:

           86|       enableParallelBuilding = true;
           87|       inherit buildCommand name;
             |              ^
           88|       passAsFile = [ "buildCommand" ]

       error: the string 'hello' is not allowed to refer to a store path (such as '!out!c3fhwyqcwakgfw51bnkgd73872f96ck0-hello-2.12.1.drv')


```
