From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Thu, 27 Feb 2025 23:55:16 +0000
Message-ID: <340136.rc1974510501@nixpkgs.nixlore.dev>
In-Reply-To: <340136.patch.33135ec3d2fe@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev> <340136.patch.33135ec3d2fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#discussion_r1974510501
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -334,6 +335,13 @@ let
>  
>      renewService = lockfileName: {
>        description = "Renew ACME certificate for ${cert}";
> +      # stop conflicting services while certs are renewed
> +      conflicts = data.conflictingServices;
> +      # start conflicting services again after cert renewal
> +      # This causes systemd to issue a warning 'multiple trigger source candidates for exit status propagation',
> +      # but this is more robust and not prone to race conditions as invoking systemctl in ExecStartPost/ExecStopPost

Agreed - I prefer the systemd solution. The error is offputting but oh well.
