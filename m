From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 14:04:17 +0000
Message-ID: <424954.rc2205033011@nixpkgs.nixlore.dev>
In-Reply-To: <424954.rc2205014809@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.rc2205014809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205033011
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -143,15 +252,21 @@ in
>        before = [ "postfix.service" ];
>        wantedBy = [ "multi-user.target" ];
>        requires = [ "postsrsd-generate-secrets.service" ];
> -      confinement.enable = true;

Yeah, sets `RootDirectory=` and lots of `BindReadOnlyPaths=` for depencies on the `PATH`. Not sure if that is worth the trouble.
