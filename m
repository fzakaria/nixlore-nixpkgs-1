From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghostty: add wrapper with configuration
Date: Thu, 20 Feb 2025 15:30:10 +0000
Message-ID: <383645.rc1963804718@nixpkgs.nixlore.dev>
In-Reply-To: <383645.patch.24f9932d295a@nixpkgs.nixlore.dev>
References: <383645@nixpkgs.nixlore.dev> <383645.patch.24f9932d295a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383645#discussion_r1963804718
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,199 +1,37 @@
> [...]
> +    text = ''
> +      options=( ${lib.concatStringsSep " " (lib.mapAttrsToList mkFlag settings)} )
> +      if [[ $# -gt 0 && "$1" == "+"* ]]; then
> +        ${lib.getExe ghostty-unwrapped} "$@"
> +      else
> +        ${lib.getExe ghostty-unwrapped} "''${options[@]}" "$@"
> +      fi
>      '';

```suggestion
  postBuild =
    ''
      wrapProgram $out/bin/ghostty \
        "''${gappsWrapperArgs[@]}" \
        ${lib.optionalString (settings != {}) "--add-flags '${lib.escapeShellArgs configFlags}'"}
      versionCheckHook
    ''
    # Link back to the unwrapped package's split outputs
    + lib.concatLines (
      map (output: "ln -s ${ghostty-unwrapped.${output}} \$${output}") (
        lib.remove "out" ghostty-unwrapped.outputs
      )
    );
    
  passthru = {
    inherit ghostty-unwrapped;

    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
      inherit (nixosTests) allTerminfo;
      nixos = nixosTests.terminal-emulators.ghostty;
    };
  } // lib.optionalAttrs (settings != { }) { inherit configFlags; };
```
Let's also move the testing over here to make sure the wrapper works
