From: "michaelfranzl" <michaelfranzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exim: create spoolDir via systemd-tmpfiles
Date: Tue, 26 Aug 2025 14:11:45 +0000
Message-ID: <385623.rc2301137157@nixpkgs.nixlore.dev>
In-Reply-To: <385623.rc1975378005@nixpkgs.nixlore.dev>
References: <385623@nixpkgs.nixlore.dev> <385623.rc1975378005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385623#discussion_r2301137157
X-GitHub-Login: michaelfranzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/exim.nix b/nixos/modules/services/mail/exim.nix
> @@ -121,20 +121,19 @@ in
>      systemd.services.exim = {
>        description = "Exim Mail Daemon";
>        wantedBy = [ "multi-user.target" ];
> +      after = [ "systemd-tmpfiles-setup.service" ];

If you search nixpkgs for `systemd-tmpfiles-setup.service`, you will find a couple of services that do it the same.

However, this is not needed, because the dependency is implicit. See https://github.com/NixOS/nixpkgs/blob/25.05/nixos/doc/manual/development/unit-handling.section.md?plain=1#L78 So this line can be removed.

I tested the removal of this line and exim starts as expected.
