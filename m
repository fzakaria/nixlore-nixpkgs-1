From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Tue, 31 Oct 2023 21:05:16 +0000
Message-ID: <263375.rc1378165212@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1378136795@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1378136795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1378165212
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/benchexec.nix b/nixos/modules/programs/benchexec.nix
> @@ -0,0 +1,95 @@
> [...]
> +  # by `options.programs.benchexec.users.type` (see below).
> +  # NOTE: If `x` is a string, existence of `config.users.users.${x}.uid`
> +  # is asserted by `config.assertions` (see below).
> +  # However, it is possible that this function is evaluated on a
> +  # nonexistent user before the assertion is evaluated, so
> +  # the case of a nonexistent user still does not throw an error,
> +  # but instead uses 'nobody'.
> +  uid = x: if builtins.isString x then (config.users.users.${x} or config.users.users.nobody).uid else x;

Do you have a suggestion on how to handle this better? "nobody" is not used, since in the cases it would, an assertion would fail (described in the comment above the commented line).
