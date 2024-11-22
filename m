From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Fri, 22 Nov 2024 09:44:38 +0000
Message-ID: <320396.rc1853636414@nixpkgs.nixlore.dev>
In-Reply-To: <320396.patch.73307b55a1e5@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev> <320396.patch.73307b55a1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#discussion_r1853636414
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  # These things are added to LD_LIBRARY_PATH, but not PATH
> +  runtimeDependencies = [ cwtch ];
> +
> +  extraWrapProgramArgs = "--prefix PATH : ${lib.makeBinPath runtimeBinDependencies}";
> +
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    sed "s|PREFIX|$out|" linux/cwtch.template.desktop >$out/share/applications/cwtch.desktop

Prefer `substitute` when possible as it has better error reporting
```suggestion
    substitute linux/cwtch.template.desktop $out/share/applications/cwtch.desktop \
      --replace-fail "PREFIX" "$out"
```
