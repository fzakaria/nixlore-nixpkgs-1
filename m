From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dovecot: add support for sieve extensions, in particular imapsieve and pipe
Date: Sun, 14 Jan 2024 19:52:14 +0000
Message-ID: <275031.rc1451792854@nixpkgs.nixlore.dev>
In-Reply-To: <275031.patch.7004ee65c2d2@nixpkgs.nixlore.dev>
References: <275031@nixpkgs.nixlore.dev> <275031.patch.7004ee65c2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275031#discussion_r1451792854
X-GitHub-Login: RaitoBezarius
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

BTW, what is the purpose of discarding here? You depend on `el` in `path` therefore the linkFarm will depend on `el`.
