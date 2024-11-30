From: "paschoal" <paschoal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Sat, 30 Nov 2024 02:15:27 +0000
Message-ID: <356622.rc1864046368@nixpkgs.nixlore.dev>
In-Reply-To: <356622.rc1863985261@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev> <356622.rc1863985261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#discussion_r1864046368
X-GitHub-Login: paschoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -1,31 +1,124 @@
> [...]
> +    wrapGAppsHook3
> +  ];
> +
> +  #
> +  # upstream does not include setup.py
> +  #
> +  patchPhase = ''
> +    cat > setup.py <<EOF

this would enter the realm of bash nuance operations

[bash.html#Here-Documents](https://www.gnu.org/savannah-checkouts/gnu/bash/manual/bash.html#Here-Documents
)
> No parameter and variable expansion, command substitution, arithmetic expansion, or filename expansion is performed on word. If any part of word is quoted, the delimiter is the result of quote removal on word, and the lines in the here-document are not expanded. If word is unquoted, all lines of the here-document are subjected to parameter expansion, command substitution, and arithmetic expansion, the character sequence \newline is ignored, and ‘\’ must be used to quote the characters ‘\’, ‘$’, and ‘`’.

sorry, I fail to see the benefit of limiting operations in this case since the unquoted is more trivial / widely used and in this case both yield the same result, can you please detail the benefit in this situation?
