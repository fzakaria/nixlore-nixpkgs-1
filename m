From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm.fetchDeps: non-deterministic hash
Date: Sun, 06 Jul 2025 16:07:55 +0000
Message-ID: <422889.c3042144280@nixpkgs.nixlore.dev>
In-Reply-To: <422889@nixpkgs.nixlore.dev>
References: <422889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422889#issuecomment-3042144280
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when you build the repo in different folders do you mean run `nix build` from a different folder or is there a way to tell nix where to put the build sandbox ?

I have the repro flake on separate physical drives and build it from there (I modified the hash in your flake for the one I always get):
```console
repro-pnpm-deps ❯ cd ~/repro-pnpm-deps 
repro-pnpm-deps ❯ nix build --rebuild
warning: Git tree '/home/gep/repro-pnpm-deps' is dirty
repro-pnpm-deps ❯ cd /hdd/repro-pnpm-deps 
repro-pnpm-deps ❯ nix build --rebuild    
warning: Git tree '/hdd/repro-pnpm-deps' is dirty
repro-pnpm-deps ❯ 
```

> In my case I believe the sandbox is always in /tmp.

I'm not sure how to check where is the build sandbox. When a build is running, I don't see new entries (eg. `ls /tmp | wc -l` is constant). IIRC previously when I was debugging a build, the sandbox was in `/tmp`

> Can you check what with `--keep-failed` and see what the permission is on `node_modules/napi-postinstall/lib/cli.js` ? In my case it is always 755.

Also what should I build with `--keep-failed`? Your repro package produces a pnpm store, where there are files like `v10/files/08/8 57352b7958603e77f9b30b27a6ace21861cefd25969ce4c7b669e635cddd71a94dc0f1a072172fdab63f719004e0f4a8bcc291668174e79e92f2a6351a61b`, but there's no `node_modules/napi-postinstall/lib/cli.js`

If you meant build your repro package with `--keep-failed`, I'm not sure how it helps in this context: I can only build one version of your repro that has files without the executable bit set. If I could it with executable bits set, then `--keep-failed` would make sense

> Also for a reproduction of the `sha256-9V5OSyYjlg7pYBZFrzaIsQXWudtMoNstkK3zNZ5SwdA=` hash I got it when building in docker without a volume:
> 
> ```
> docker run nixos/nix nix build github:jfraudeau/repro-pnpm-deps --extra-experimental-features nix-command --extra-experimental-features flakes
> ```

Unfortunately it's still the same `sha256-pujz8LubvkaLuRcJgCc/agDDiiJEqJ9JqPcC+nvs1kU=` hash for me

> Regarding the name for a new version, I think there was a discussion about putting the fetcher outside of the `pnpm` package like `lib.fetchNpmDeps` and `lib.fetchYarnDeps`

Great idea, I almost entirely forgot about it, I'll check it later :)
