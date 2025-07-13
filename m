From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Sun, 13 Jul 2025 00:33:57 +0000
Message-ID: <422076.rc2203035394@nixpkgs.nixlore.dev>
In-Reply-To: <422076.patch.2c111ce34333@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.patch.2c111ce34333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2203035394
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -96,6 +96,9 @@
>  
>  - `services.clamsmtp` is unmaintained and was removed from Nixpkgs.
>  
> +- The option `security.acme.preliminarySelfsigned` has been removed to support a more streamlined
> +  ACME unit dependency configuration.

I think we need a note on acme-finished.target and also the fact that system activation will complete before all certs have been renewed/acquired.
