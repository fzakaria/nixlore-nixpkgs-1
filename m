From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Wed, 07 Aug 2024 23:55:17 +0000
Message-ID: <301350.rc1708138256@nixpkgs.nixlore.dev>
In-Reply-To: <301350.rc1706248329@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.rc1706248329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1708138256
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/default.nix b/pkgs/build-support/replace-vars/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +path: attrs:
> +
> +let
> +  # We use `--replace-fail` instead of `--subst-var-by` so that if the thing isn't there, we fail.
> +  subst-var-by = name: value: [
> +    "--replace-fail"
> +    (lib.escapeShellArg "@${toString name}@")
> +    (lib.escapeShellArg (toString value))

> it just concats lists using `" "` without any escaping

What's worse, is that it converts absolute paths to strings without context, creating "references" to paths that may not exist on the target host, like `/home/user/src/foo`.
Good riddance!
