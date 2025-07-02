From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Wed, 02 Jul 2025 06:15:28 +0000
Message-ID: <420043.rc2179205904@nixpkgs.nixlore.dev>
In-Reply-To: <420043.rc2178705760@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.rc2178705760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2179205904
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -4,15 +4,82 @@
> [...]
> +              bool
> +              nonEmptyStr
> +              path
> +              int
> +            ])
> +          );
> +        options = {
> +          # space_left needs to be larger than admin_space_left, yet they default to be the same if left open.

Maybe. Problem is, this does not have to be a number, it can also be e.g. `"10%"`, and the other can be a number, making assertions extremely awkward (and fully impossible if one is % and the other is absolute).
