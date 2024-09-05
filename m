From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objdiff: init at 2.0.0
Date: Thu, 05 Sep 2024 14:10:00 +0000
Message-ID: <335478.rc1745618886@nixpkgs.nixlore.dev>
In-Reply-To: <335478.patch.2341ddd64038@nixpkgs.nixlore.dev>
References: <335478@nixpkgs.nixlore.dev> <335478.patch.2341ddd64038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335478#discussion_r1745618886
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objdiff/package.nix b/pkgs/by-name/ob/objdiff/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      --replace-fail ".all_git()" ".disable_git()"
> +
> +    # objdiff-cli doesn't use vergen, but its own bespoke invocation of the git
> +    # CLI. Remove the entire build script, and provide the data ourselves.
> +    rm objdiff-cli/build.rs
> +    substituteInPlace objdiff-cli/Cargo.toml \
> +      --replace-fail 'build = "build.rs"' ""
> +  '';

Non-blocker, but useful to avoid unnecessary rebuilds:

```suggestion
  prePatch = 
    # Don't use git, we don't have a .git. We'll pass the required data manually
    # through environment variables.
    ''
      substituteInPlace objdiff-gui/build.rs \
        --replace-fail ".all_git()" ".disable_git()"
    ''
    # objdiff-cli doesn't use vergen, but its own bespoke invocation of the git
    # CLI. Remove the entire build script, and provide the data ourselves.
    + ''
      rm objdiff-cli/build.rs
      substituteInPlace objdiff-cli/Cargo.toml \
        --replace-fail 'build = "build.rs"' ""
    '';
```
