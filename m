From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Tue, 28 Nov 2023 21:05:27 +0000
Message-ID: <270727.rc1408419388@nixpkgs.nixlore.dev>
In-Reply-To: <270727.patch.dbd8cb9d460a@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.patch.dbd8cb9d460a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1408419388
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/etc-overlay.section.md b/nixos/doc/manual/development/etc-overlay.section.md
> @@ -0,0 +1,28 @@
> [...]
> +
> +```nix
> +system.etc.overlay.mutable = false;
> +```
> +
> +The overlay is atomically replaced during system switch. However, files that
> +have been modified will NOT be overwritten. This is the biggest change compare
> +to the perl-based system.

Does this mean that toggling `mutable` to `true`. Making edits and then toggling to `false` resets `/etc` back to it's original configuration?
