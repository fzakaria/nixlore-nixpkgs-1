From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 15:49:23 +0000
Message-ID: <372979.rc1995814555@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995814555
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -561,66 +561,9 @@ in
> [...]
> -                        ${lib.optionalString (k ? bits) "-b ${toString k.bits}"} \
> -                        ${lib.optionalString (k ? rounds) "-a ${toString k.rounds}"} \
> -                        ${lib.optionalString (k ? comment) "-C '${k.comment}'"} \
> -                        ${lib.optionalString (k ? openSSHFormat && k.openSSHFormat) "-o"} \
> -                        -f "${k.path}" \
> -                        -N ""
> -                  fi
> -                '')}

Super glad to see this in its own service.
