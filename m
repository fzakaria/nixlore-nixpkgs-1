From: "amethys7dev" <amethys7dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.generic: Self rpath prefix cannot handle spaces in $PWD
Date: Wed, 11 Jun 2025 17:47:26 +0000
Message-ID: <415892.c2963679869@nixpkgs.nixlore.dev>
In-Reply-To: <415892@nixpkgs.nixlore.dev>
References: <415892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415892#issuecomment-2963679869
X-GitHub-Login: amethys7dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do things work correctly with `__structuredAttrs = true;`?

Unfortunately not when adding it in my devShell like so:
```nix
      devShells = {
        x86_64-linux.default = pkgs.mkShell {
          __structuredAttrs = true;
          # [...]
        };
      };
```

Doing the same thing with `NIX_NO_SELF_RPATH = 1;` does work, but I can't imagine that is ideal as it's bypassing the functionality.
