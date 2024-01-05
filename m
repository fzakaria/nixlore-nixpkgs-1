From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] check-by-name: Refactor to prepare for enforcing `pkgs/by-name`, make `--base` required
Date: Fri, 05 Jan 2024 02:33:55 +0000
Message-ID: <278805.rc1442446236@nixpkgs.nixlore.dev>
In-Reply-To: <278805.patch.4cd2e64db339@nixpkgs.nixlore.dev>
References: <278805@nixpkgs.nixlore.dev> <278805.patch.4cd2e64db339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278805#discussion_r1442446236
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/ratchet.rs b/pkgs/test/nixpkgs-check-by-name/src/ratchet.rs
> @@ -57,29 +46,61 @@ impl Package {
> [...]
> +    /// relevant.
> +    Tight,
> +}
> +
> +/// A trait for a specific ratchet check for an attribute.
> +trait AttributeRatchet: Sized {
> +    /// What error to produce in case the ratchet went in the wrong direction
> +    fn to_error(name: &str, context: &Self, existed_before: bool) -> NixpkgsProblem;

This looks like a `IntoNixpkgsProblem` trait. I think it can consume `Self`, and have `context` be `self`.
