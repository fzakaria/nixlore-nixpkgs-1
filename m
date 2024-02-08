From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve `pkgs/by-name` code, minor fix
Date: Thu, 08 Feb 2024 01:19:15 +0000
Message-ID: <287083.rc1482301528@nixpkgs.nixlore.dev>
In-Reply-To: <287083.patch.89a7afabf8f4@nixpkgs.nixlore.dev>
References: <287083@nixpkgs.nixlore.dev> <287083.patch.89a7afabf8f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287083#discussion_r1482301528
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -265,113 +358,117 @@ fn handle_non_by_name_attribute(
> [...]
> +    let uses_by_name =
> +        // This is a big ol' match on various properties of the attribute
> +
> +        // First, it needs to succeed evaluation. We can't know whether an attribute could be
> +        // migrated to `pkgs/by-name` if it doesn't evaluate, since we need to check that it's a
> +        // derivation.
> +        //
> +        // This only has the minor negative effect that if a PR that breaks evaulation

evaulation => evaluation
