From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Mon, 04 Aug 2025 14:35:09 +0000
Message-ID: <422076.rc2251697008@nixpkgs.nixlore.dev>
In-Reply-To: <422076.patch.98ecc9035d67@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.patch.98ecc9035d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2251697008
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -553,24 +562,27 @@ let
> [...]
> -              This may mean your DNS records are set up incorrectly. \
> -              ${lib.optionalString (cfg.preliminarySelfsigned) "Selfsigned certs are in place and dependant services will still start."}
> -            # Exit 10 so that users can potentially amend SuccessExitStatus to ignore this error.
> -            # High number to avoid Systemd reserved codes.
> -            exit 10
> +          else
> +            # Do a full run
> +            if ! lego ${runOpts}; then

Why the change from elif? There's no logical change here and it's an unnecessary git diff delta
