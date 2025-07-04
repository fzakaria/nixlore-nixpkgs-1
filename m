From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbar: init at 0-unstable-2026-08-12
Date: Fri, 04 Jul 2025 12:43:46 +0000
Message-ID: <422396.rc2185278284@nixpkgs.nixlore.dev>
In-Reply-To: <422396.patch.b5c766ecefa1@nixpkgs.nixlore.dev>
References: <422396@nixpkgs.nixlore.dev> <422396.patch.b5c766ecefa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422396#discussion_r2185278284
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysbar/package.nix b/pkgs/by-name/sy/sysbar/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  postInstall = ''
> +    # Wrap the sysbar binary to include its own lib directory in
> +    # LD_LIBRARY_PATH.  Please see:
> +    # https://github.com/System64fumo/sysbar/issues/6
> +    wrapProgram $out/bin/sysbar \
> +      --prefix LD_LIBRARY_PATH : "$out/lib:${lib.makeLibraryPath buildInputs}"

```suggestion
    wrapProgram $out/bin/sysbar \
      --prefix LD_LIBRARY_PATH : "$out/lib:${lib.makeLibraryPath finalAttrs.buildInputs}"
```
