From: "limouren" <limouren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.7 -> 0.1.9
Date: Mon, 07 Jul 2025 09:46:26 +0000
Message-ID: <421992.c3044221100@nixpkgs.nixlore.dev>
In-Reply-To: <421992@nixpkgs.nixlore.dev>
References: <421992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421992#issuecomment-3044221100
X-GitHub-Login: limouren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @deftdawg I have successes with using `npm-lockfile-fix` in `fetchFromGitHub.postFetch`: https://github.com/limouren/dotfiles/blob/352cec24447cd696b0dd862454ff9594b15463c6/packages/gemini-cli.nix#L16
> 
> Is that reproducible though?

I can reproduce the same error with `nixpkgs-review`:

```
❯ nix run nixpkgs#nixpkgs-review -- pr 421992
# omitted for brevity

$ nix build --file /nix/store/7x57d39idc6qwhbqn522dil49fgii3c6-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/Users/limouren/.cache/nixpkgs-review/pr-421992-1/nixpkgs nixpkgs-overlays=/var/folders/d_/ztr6kc0s6_93ywr4cf51p7k00000gn/T/tmpcj1urcyj' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --argstr local-system aarch64-darwin --argstr nixpkgs-path /Users/limouren/.cache/nixpkgs-review/pr-421992-1/nixpkgs --argstr nixpkgs-config-path /var/folders/d_/ztr6kc0s6_93ywr4cf51p7k00000gn/T/tmpkmdkipu4.nix --argstr attrs-path /Users/limouren/.cache/nixpkgs-review/pr-421992-1/attrs.nix
error: builder for '/nix/store/i49rxzgzi8g472vmi7cnzzna1zfbk78p-gemini-cli-0.1.9.drv' failed with exit code 1;
       last 21 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/zb270ilz3wcsw1zcyjhw3iawjfzjlnlh-source
       > source root is source
       > Running phase: patchPhase
       > Executing npmConfigHook
       > Configuring npm
       > Validating consistency between /private/tmp/nix-build-gemini-cli-0.1.9.drv-1/source/package-lock.json and /nix/store/9ay2d2ahzj2l1nbi2ikrgsx2ydyx60nm-npm-deps/package-lock.json
       > Setting npm_config_cache to /nix/store/9ay2d2ahzj2l1nbi2ikrgsx2ydyx60nm-npm-deps
       > Installing dependencies
       > npm error code ENOTCACHED
       > npm error request to https://registry.npmjs.org/ws failed: cache mode is 'only-if-cached' but no cached response is available.
       > npm error Log files were not written due to an error writing to the directory: /nix/store/9ay2d2ahzj2l1nbi2ikrgsx2ydyx60nm-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       >
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
       >
       For full logs, run 'nix log /nix/store/i49rxzgzi8g472vmi7cnzzna1zfbk78p-gemini-cli-0.1.9.drv'.
error: 1 dependencies of derivation '/nix/store/c8n0rw7s6c31az79q1fvj8pjqqq49g84-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/421992
--------- Report for 'aarch64-darwin' ---------
1 package failed to build:
gemini-cli
```

npmDepsHash in this PR seems to be correct:

```
❯ nix-shell -p prefetch-npm-deps --run "curl -L https://github.com/google-gemini/gemini-cli/archive/refs/tags/v0.1.9.tar.gz | tar -xz && prefetch-npm-deps gemini-cli-0.1.9/package-lock.json"
fetching github input 'github:NixOS/nixpkgs/nixpkgs-unstable'
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 2390k    0 2390k    0     0  1764k      0 --:--:--  0:00:01 --:--:-- 3134k
sha256-d1PQhXk9Nz0EduemwuLfS0lNOR+GwSc53wBn/k/l5tU=
```

And if we look at diff of package-lock.json between 1.0.7 and 1.0.9, we can see some `resolved` and `integrity` are removed for some packages:

https://github.com/google-gemini/gemini-cli/compare/v0.1.7...v0.1.9#diff-053150b640a7ce75eff69d1a22cae7f0f94ad64ce9a855db544dda0929316519

![image](https://github.com/user-attachments/assets/6f469d43-2585-4bcd-8eb8-6403ace8289c)
