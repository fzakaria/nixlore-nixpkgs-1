From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Thu, 29 May 2025 20:32:22 +0000
Message-ID: <404233.rc2114705130@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.73e8a483e6ba@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.73e8a483e6ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2114705130
X-GitHub-Login: gabyx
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

question/suggestion: Should we really not by default do `"-e" "s/a/b"` -> isn't this slightly safer and less finicky?
