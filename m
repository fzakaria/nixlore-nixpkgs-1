From: "jfraudeau" <jfraudeau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm.fetchDeps: non-deterministic hash
Date: Sun, 06 Jul 2025 15:12:20 +0000
Message-ID: <422889.c3041944934@nixpkgs.nixlore.dev>
In-Reply-To: <422889@nixpkgs.nixlore.dev>
References: <422889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422889#issuecomment-3041944934
X-GitHub-Login: jfraudeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking at it @gepbird !
These results are very surprising, when you build the repo in different folders do you mean run `nix build` from a different folder or is there a way to tell nix where to put the build sandbox ? In my case I believe the sandbox is always in `/tmp`. Can you check what with `--keep-failed` and see what the permission is on `node_modules/napi-postinstall/lib/cli.js` ? In my case it is always 755.

Also for a reproduction of the `sha256-9V5OSyYjlg7pYBZFrzaIsQXWudtMoNstkK3zNZ5SwdA=` hash I got it when building in docker without a volume:
```
docker run nixos/nix nix build github:jfraudeau/repro-pnpm-deps --extra-experimental-features nix-command --extra-experimental-features flakes
```

Regarding the name for a new version, I think there was a discussion about putting the fetcher outside of the `pnpm` package like `lib.fetchNpmDeps` and `lib.fetchYarnDeps`
