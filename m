From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 17 May 2025 13:10:22 +0000
Message-ID: <388463.c2888384701@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2888384701
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

been running this PR myself for a few weeks & everything seems ok

still a little conflicted on how to handle sieve scripts though: there's a `preStart` script that compiles & `chown`s sieve scripts to `stateDir` based on `cfg.sieve.scripts`, which obviously doesn't work when using something like:

```nix
services.dovecot2.settings."sieve_script after".path = (pkgs.writeText "after.sieve" "[...]");
```

because then you're just pointing to the uncompiled sieve script in the Nix store.

I did try this for a bit and it seems like Dovecot just compiles the script on the fly, and while it does error about not being able to write the compiled script or logs to the Nix store, it seemed to work...

In the end I just used `preStart = pkgs.lib.mkAfter ''[...]''` to write the script to `/var/lib/dovecot/sieve`, which is a better solution but it means that `services.dovecot2.settings` is useless for defining sieve scripts
