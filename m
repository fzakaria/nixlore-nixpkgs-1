From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/public-inbox: enable and test confinement
Date: Tue, 24 Dec 2024 11:33:48 +0000
Message-ID: <311181.rc1896674100@nixpkgs.nixlore.dev>
In-Reply-To: <311181.rc1896623210@nixpkgs.nixlore.dev>
References: <311181@nixpkgs.nixlore.dev> <311181.rc1896623210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311181#discussion_r1896674100
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -126,28 +117,9 @@ let
> [...]
> -        ProtectControlGroups = true;
> -        ProtectKernelModules = true;
> -        ProtectKernelTunables = true;
>        };
>        confinement = {
> -        # Until we agree upon doing it directly here in NixOS
> -        # https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-1115768447
> -        # let the user choose to enable the confinement with:

Thanks! OOC, in https://github.com/NixOS/nixpkgs/pull/234641 (which maybe I should finish), I noted that DynamicUser was not compatible with confinement.  Do you know if that's changed?
