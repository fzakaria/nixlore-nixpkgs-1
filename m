From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exim: create spoolDir via systemd-tmpfiles
Date: Fri, 28 Feb 2025 13:01:23 +0000
Message-ID: <385623.rc1975378005@nixpkgs.nixlore.dev>
In-Reply-To: <385623.patch.4f21ac3e6263@nixpkgs.nixlore.dev>
References: <385623@nixpkgs.nixlore.dev> <385623.patch.4f21ac3e6263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385623#discussion_r1975378005
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/exim.nix b/nixos/modules/services/mail/exim.nix
> @@ -121,20 +121,19 @@ in
>      systemd.services.exim = {
>        description = "Exim Mail Daemon";
>        wantedBy = [ "multi-user.target" ];
> +      after = [ "systemd-tmpfiles-setup.service" ];

Hmm I don't recall ever seeing another service using `systemd-tmpfiles` explicitly ordering after that setup, is it really necessary?
