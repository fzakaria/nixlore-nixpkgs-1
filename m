From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-tree-sitter: init at 1.1.2
Date: Fri, 23 Aug 2024 02:44:10 +0000
Message-ID: <333951.rc1728173869@nixpkgs.nixlore.dev>
In-Reply-To: <333951.patch.e81bb18a0f23@nixpkgs.nixlore.dev>
References: <333951@nixpkgs.nixlore.dev> <333951.patch.e81bb18a0f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333951#discussion_r1728173869
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix b/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-v0DNcWPoHdquOlyPoPLoFulz66yCPR1W1Z3uuTjli5k=";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion { package = kak-tree-sitter-unwrapped; };
> +  };

Another idea:
```suggestion
    wrapper = callPackage ./wrapper.nix { };
  };
```

in which the wrapper has the same code you implemented as kak-tree-sitter-wrapped.

This way all files related to kak-tree-sitter are in the same directory.

Finally you can create an alias in all-packages.nix:

```nix
kak-tree-sitter-wrapped = kak-tree-sitter.wrapper;
```
