From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: 0.11.8 -> 0.12.2
Date: Mon, 26 May 2025 20:04:44 +0000
Message-ID: <409178.rc2107812816@nixpkgs.nixlore.dev>
In-Reply-To: <409178.rc2107810618@nixpkgs.nixlore.dev>
References: <409178@nixpkgs.nixlore.dev> <409178.rc2107810618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409178#discussion_r2107812816
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -141,10 +145,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      # Failed to read system DNS config: io error: No such file or directory (os error 2)
>      "--skip=smtp::inbound::vrfy::vrfy_expn"
> +    # Failed to read system DNS config: io error: No such file or directory (os error 2)
> +    "--skip=smtp::inbound::vrfy::vrfy_expn"
>      # thread 'smtp::management::queue::manage_queue' panicked at tests/src/smtp/inbound/mod.rs:45:23:
>      # No queue event received.
>      # NOTE: Test unreliable on high load systems
> -    "--skip=smtp::management::queue::manage_queue"

Whoops that shouldn't actually be removed. I played around with the tests and forgot to revert that. Fixed now.
