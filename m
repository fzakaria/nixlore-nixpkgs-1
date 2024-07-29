From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineWow64Packages.unstableFull: 9.12 -> 9.13
Date: Mon, 29 Jul 2024 17:04:20 +0000
Message-ID: <327371.c2256456293@nixpkgs.nixlore.dev>
In-Reply-To: <327371@nixpkgs.nixlore.dev>
References: <327371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327371#issuecomment-2256456293
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode it's because you have `git` in `PATH`, and the `gitapply.sh` script will use `git apply` if it's available:

```
 111   │ # Redirect to git apply if available
 112   │ if [ "$nogit" -eq 0 ] && command -v git >/dev/null 2>&1; then
 113   │     exec git apply --whitespace=nowarn "$@"
 114   │     exit 1
 115   │ fi
```

When running `nix build` there's no `git` command in `patchPhase` as it's not in `nativeBuildInputs`, so the script falls back to using the regular `patch` command, which apparently has some problems with these patches. Adding `gitMinimal` to `nativeBuildInputs` fixes this.
