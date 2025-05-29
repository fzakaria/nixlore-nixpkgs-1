From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Thu, 29 May 2025 21:33:23 +0000
Message-ID: <404233.rc2114783500@nixpkgs.nixlore.dev>
In-Reply-To: <404233.rc2114705130@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.rc2114705130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2114783500
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -2958,6 +2958,41 @@ runTests {
> [...]
> +      ];
> +      n = false;
> +      data = builtins.toJSON { id = 0; };
> +    };
> +
> +    expected = [
> +      "--data={\"id\":0}"
> +      "-es/a/b/"

GNU utilities require that, when an option has an *optional* argument, the argument must appear immediately after the short option. For example, `sed`'s `-i` (or `--in-place`) option can *optionally* take a suffix to create a backup file. If the argument doesn't follow immediately after the option name, `sed` will simply treat the argument that follows as a positional argument. Meaning: `sed -e s/a/b/ -i.bak input` will work as expected, meanwhile `sed -e s/a/b/ -i .bak input` will error: `sed: can't read .bak: No such file or directory`.
