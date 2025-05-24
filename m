From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Allow not configuring the intermediatePasswordFile
Date: Sat, 24 May 2025 19:22:50 +0000
Message-ID: <410589.rc2105910561@nixpkgs.nixlore.dev>
In-Reply-To: <410589.patch.8c51e99b96d8@nixpkgs.nixlore.dev>
References: <410589@nixpkgs.nixlore.dev> <410589.patch.8c51e99b96d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410589#discussion_r2105910561
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -64,6 +64,7 @@ in
>            inStore = false;
>            absolute = true;
>          };
> +        default = null;

Does this work? Wouldn't it require the type to be `nullOr ...`?

Are we sure we want the default to be for this to be unset? Or should we just allow people to unset it?
