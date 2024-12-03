From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Tue, 03 Dec 2024 16:01:13 +0000
Message-ID: <320783.rc1867997090@nixpkgs.nixlore.dev>
In-Reply-To: <320783@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1867997090
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
> @@ -125,12 +154,19 @@ def fetchRepo() -> None:
> [...]
>                  )
>              )
> +
> +            # Load the data since we need the grammar path to execute the tests
> +            data = json.loads(res)
> +
> +            # Test the grammar with Tree-sitter and set the isBroken flag accordingly
> +            data['isBroken'] = not check_grammar(data)

We should probably only add that if it applies, and remove it if not. This PR now changes lots of files for no good reason.
