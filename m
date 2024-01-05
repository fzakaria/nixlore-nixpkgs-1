From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] check-by-name: Refactor to prepare for enforcing `pkgs/by-name`, make `--base` required
Date: Fri, 05 Jan 2024 02:28:29 +0000
Message-ID: <278805.rc1442444180@nixpkgs.nixlore.dev>
In-Reply-To: <278805.patch.4cd2e64db339@nixpkgs.nixlore.dev>
References: <278805@nixpkgs.nixlore.dev> <278805.patch.4cd2e64db339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278805#discussion_r1442444180
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/ratchet.rs b/pkgs/test/nixpkgs-check-by-name/src/ratchet.rs
> @@ -57,29 +46,61 @@ impl Package {
> [...]
>  }
> 
> -/// The ratchet value of a single package in `pkgs/by-name`
> +/// The ratchet state of a generic ratchet check.
> +pub enum RatchetState<Context> {
> +    /// The ratchet is loose, it can be tightened more.
> +    /// In other words, this is the legacy state we're trying to move away from.
> +    /// Introducing new instances is now allowed but previous instances will continue to be allowed.

now => not.
