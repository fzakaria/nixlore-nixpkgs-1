From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `inheritPath` argument to `writeShellApplication`
Date: Sun, 16 Feb 2025 16:15:21 +0000
Message-ID: <382507.rc1957361901@nixpkgs.nixlore.dev>
In-Reply-To: <382507.rc1957310470@nixpkgs.nixlore.dev>
References: <382507@nixpkgs.nixlore.dev> <382507.rc1957310470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382507#discussion_r1957361901
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -269,6 +269,12 @@ rec {
> [...]
>         */
>        derivationArgs ? { },
> +      /*
> +         Whether to inherit the current `$PATH` in the script.
> +
> +         Type: Bool
> +      */
> +      inheritPath ? true

it's not really pure, since other environment variables would still be inherited. So inheritPath would be more correct in this case
