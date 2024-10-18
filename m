From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight-qt: 6.0.1 -> 6.1.0
Date: Fri, 18 Oct 2024 03:16:20 +0000
Message-ID: <343717.c2421209691@nixpkgs.nixlore.dev>
In-Reply-To: <343717@nixpkgs.nixlore.dev>
References: <343717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343717#issuecomment-2421209691
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reinstalled Nix and its related softwares, but it does not build in my local (aarch64-darwin).
Nix throws the following errors, different from the previous ones.

```
1 package updated:
moonlight-qt (6.0.1 → 6.1.0)

$ nix build --file /nix/store/vixjgcnc8br92cnf4n3vyzq7fklakfih-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-she
ll.nix --nix-path 'nixpkgs=/Users/momeemt/.cache/nixpkgs-review/pr-343717-2/nixpkgs nixpkgs-overlays=/var/folders/09/9ttjqns51hx4cl_3c96llt_r00
00gp/T/tmp40c_0jlh' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --args
tr system aarch64-darwin --argstr nixpkgs-path /Users/momeemt/.cache/nixpkgs-review/pr-343717-2/nixpkgs --argstr nixpkgs-config-path /var/folde
rs/09/9ttjqns51hx4cl_3c96llt_r0000gp/T/tmpzgk9i3ll.nix --argstr attrs-path /Users/momeemt/.cache/nixpkgs-review/pr-343717-2/attrs.nix
error: builder for '/nix/store/0pa9p1a79vma071ffg3qfd3sq3lc1h4m-moonlight-qt-6.1.0.drv' failed with exit code 2;
       last 10 log lines:
       > streaming/streamutils.cpp:203:22: warning: comparison of integers of different signs: 'int' and 'uint32_t' (aka 'unsigned int') [-Wsig
n-compare]
       >     if (displayIndex >= displayCount) {
       >         ~~~~~~~~~~~~ ^  ~~~~~~~~~~~~
       > 1 warning and 2 errors generated.
       > make[2]: *** [Makefile.Release:4268: release/streamutils.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[2]: Leaving directory '/private/tmp/nix-build-moonlight-qt-6.1.0.drv-0/source/app'
       > make[1]: *** [Makefile:45: release] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-moonlight-qt-6.1.0.drv-0/source/app'
       > make: *** [Makefile:107: sub-app-make_first] Error 2
       For full logs, run 'nix-store -l /nix/store/0pa9p1a79vma071ffg3qfd3sq3lc1h4m-moonlight-qt-6.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/gak1c5g8n9wq2pgd3aid1clklzmjasj5-review-shell.drv' failed to build
```
