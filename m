From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Sun, 01 Dec 2024 20:01:42 +0000
Message-ID: <356622.rc1864999403@nixpkgs.nixlore.dev>
In-Reply-To: <356622.rc1863985261@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev> <356622.rc1863985261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#discussion_r1864999403
X-GitHub-Login: pluiedev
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

My 2¢ is to follow whatever ShellCheck recommends, and it seems to be completely happy with unquoted heredocs:
```console
$ echo -e "#!/usr/bin/env bash\ncat <<EOF\ntest\nEOF" | shellcheck - && echo "okay"
okay
```
