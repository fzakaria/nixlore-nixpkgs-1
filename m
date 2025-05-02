From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goto: init at 2.1.0-unstable-2020-11-15
Date: Fri, 02 May 2025 12:27:24 +0000
Message-ID: <403594.rc2071542257@nixpkgs.nixlore.dev>
In-Reply-To: <403594.patch.c4419e283bd7@nixpkgs.nixlore.dev>
References: <403594@nixpkgs.nixlore.dev> <403594.patch.c4419e283bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403594#discussion_r2071542257
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goto/package.nix b/pkgs/by-name/go/goto/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  passthru.tests.basic-usage = runCommand "goto-basic-usage" { } ''
> +    # Mock `complete` since the builder `pkgs.bash` is not interactive.
> +    complete() { return; }
> +
> +    # Mock `$XDG_CONFIG_HOME` since `$HOME=/homeless-shelter` does not exist.
> +    export XDG_CONFIG_HOME="$(mktemp -d)"
> +
> +    source ${goto}/share/goto.sh

Instead of passing goto to itself, better use `finalAttrs`:
```suggestion
    source ${finalAttrs.finalPackage}/share/goto.sh
```
