From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] check-by-name: Refactor to prepare for enforcing `pkgs/by-name`, make `--base` required
Date: Mon, 08 Jan 2024 16:18:51 +0000
Message-ID: <278805.rc1444941040@nixpkgs.nixlore.dev>
In-Reply-To: <278805.patch.a1db0cdf9bb5@nixpkgs.nixlore.dev>
References: <278805@nixpkgs.nixlore.dev> <278805.patch.a1db0cdf9bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278805#discussion_r1444941040
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -6,33 +6,48 @@ use std::path::Path;
> [...]
>  #[derive(Deserialize)]
> -struct AttributeInfo {
> -    variant: AttributeVariant,
> +enum ByNameAttribute {
> +    /// The attribute doesn't exist at all
> +    Missing,
> +    Existing(AttributeInfo),
> +}

These types are much clearer than what came before.
