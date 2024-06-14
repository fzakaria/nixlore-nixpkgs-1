From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] autotools-language-server: init at 0.0.19
Date: Fri, 14 Jun 2024 07:50:22 +0000
Message-ID: <316901.rc1639418622@nixpkgs.nixlore.dev>
In-Reply-To: <316901.rc1638769489@nixpkgs.nixlore.dev>
References: <316901@nixpkgs.nixlore.dev> <316901.rc1638769489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316901#discussion_r1639418622
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-languages/default.nix b/pkgs/development/python-modules/tree-sitter-languages/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # hases in the repository as well, in repos.txt.
> +    forceFetchGit = true;
> +    postFetch = ''
> +      cd $out
> +      substitute build.py get-repos.py \
> +        --replace-fail "from tree_sitter import Language" "" \
> +        --replace-fail 'print(f"{sys.argv[0]}: Building", languages_filename)' "exit(0)"
> +      ${python.pythonOnBuildForHost}/bin/python get-repos.py

Thanks!
