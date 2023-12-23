From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam/u2f: implement RFC0042
Date: Sat, 23 Dec 2023 17:13:50 +0000
Message-ID: <276106.rc1435656026@nixpkgs.nixlore.dev>
In-Reply-To: <276106.patch.fcccfb9e48a3@nixpkgs.nixlore.dev>
References: <276106@nixpkgs.nixlore.dev> <276106.patch.fcccfb9e48a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276106#discussion_r1435656026
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1200,33 +1152,106 @@ in
> [...]
> +          Options to pass to the PAM module.
>  
> -          If you set this option to `true`,
> -          `cue` option is added to `pam-u2f`
> -          module and reminder message will be displayed.
> +          Boolean values render just the key if true, and nothing if false.
> +          Null values are ignored.
> +          All other values are rendered as key-value pairs.

nitpick: This could be pulled out into a common string instead of duplicating it. It will probably be useful in other options.

Alternatively, we could say something like "see `security.pam.services.<service>.rules.<type>.<rule>.settings` for details", although right now that setting is hidden as experimental, and that path is a mouthful.
