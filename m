From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use cacert in Nextcloud
Date: Tue, 13 May 2025 10:21:56 +0000
Message-ID: <406252.rc2086471533@nixpkgs.nixlore.dev>
In-Reply-To: <406252.r2836092011@nixpkgs.nixlore.dev>
References: <406252@nixpkgs.nixlore.dev> <406252.r2836092011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406252#discussion_r2086471533
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -94,6 +94,14 @@ in
> [...]
>      };
> +
> +    security.pki.cacertPackage = lib.mkOption {
> +      type = lib.types.package;
> +      readOnly = true;
> +      description = ''
> +        (Read-only) the path to the final package containing the bundle of certificate authorities as a single file.
> +      '';

maybe add a `defaultText` with the expression from above so that it's clear in the manual what this is?
