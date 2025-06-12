From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Allow not configuring the intermediatePasswordFile
Date: Thu, 12 Jun 2025 09:12:56 +0000
Message-ID: <410589.rc2142136025@nixpkgs.nixlore.dev>
In-Reply-To: <410589.rc2105910561@nixpkgs.nixlore.dev>
References: <410589@nixpkgs.nixlore.dev> <410589.rc2105910561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410589#discussion_r2142136025
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -64,6 +64,7 @@ in
>            inStore = false;
>            absolute = true;
>          };
> +        default = null;

You're right about the type.

I think having null as a default value is ok, because whether a password is needed depends on the certificates.
I would expect that I only need to set options that are relevant for my setup and not actively turn off stuff to make it work.
