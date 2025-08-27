From: "michaelfranzl" <michaelfranzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exim: create spoolDir via systemd-tmpfiles
Date: Wed, 27 Aug 2025 18:42:49 +0000
Message-ID: <385623.rc2305011370@nixpkgs.nixlore.dev>
In-Reply-To: <385623.rc1975378005@nixpkgs.nixlore.dev>
References: <385623@nixpkgs.nixlore.dev> <385623.rc1975378005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385623#discussion_r2305011370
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

Thanks! But please note that after commenting here, I decided to create a competing fix according to @bjornfor solution. See my comment on the main issue https://github.com/NixOS/nixpkgs/issues/385522#issuecomment-3224523012 .
