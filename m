From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Sun, 13 Jul 2025 00:37:21 +0000
Message-ID: <422076.rc2203035772@nixpkgs.nixlore.dev>
In-Reply-To: <422076.patch.98ecc9035d67@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.patch.98ecc9035d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2203035772
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -340,16 +315,17 @@ let
> [...]
> +      inherit accountHash cert;
>  
>        group = data.group;
>  
>        renewTimer = {
>          description = "Renew ACME Certificate for ${cert}";
>          wantedBy = [ "timers.target" ];
> +        unitConfig."X-OnlyManualStart" = true;

Could you add a comment for future maintainers explaining why you added this?
