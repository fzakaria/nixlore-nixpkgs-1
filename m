From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add-determinism: init at 0.5.0
Date: Sun, 26 Jan 2025 14:48:04 +0000
Message-ID: <376957.c2614454944@nixpkgs.nixlore.dev>
In-Reply-To: <376957@nixpkgs.nixlore.dev>
References: <376957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376957#issuecomment-2614454944
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review on x86_64-linux
```shell
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 515, done.
remote: Counting objects: 100% (351/351), done.
remote: Compressing objects: 100% (54/54), done.
remote: Total 515 (delta 326), reused 304 (delta 297), pack-reused 164 (from 2)
Receiving objects: 100% (515/515), 461.97 KiB | 209.00 KiB/s, done.
Resolving deltas: 100% (338/338), completed with 163 local objects.
From https://github.com/NixOS/nixpkgs
 * [new branch]                master     -> refs/nixpkgs-review/0
$ git worktree add /home/emin/.cache/nixpkgs-review/rev-f563a95e8aa4dd3ed2a222bd539530da8e968bf0/nixpkgs 2e3445f01e4ccf43684fc1c8b8cb17376ddf4033
Preparing worktree (detached HEAD 2e3445f01e4c)
Updating files: 100% (45812/45812), done.
HEAD is now at 2e3445f01e4c home-assistant-custom-components.philips_airpurifier_coap: 0.28.0 -> 0.34.0 (#376975)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/emin/.cache/nixpkgs-review/rev-f563a95e8aa4dd3ed2a222bd539530da8e968bf0/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1028551-0/tmpuv04s0cn -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff f563a95e8aa4dd3ed2a222bd539530da8e968bf0
Auto-merging maintainers/maintainer-list.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/emin/.cache/nixpkgs-review/rev-f563a95e8aa4dd3ed2a222bd539530da8e968bf0/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1028551-0/tmpuv04s0cn -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
1 package added:
add-determinism (init at 2024-12-22)


$ nom build --file /nix/store/4vabki9q1bm73xzlr9rdl010wj9r3kqx-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/emin/.cache/nixpkgs-review/rev-f563a95e8aa4dd3ed2a222bd539530da8e968bf0/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1028551-0/tmpuv04s0cn' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/emin/.cache/nixpkgs-review/rev-f563a95e8aa4dd3ed2a222bd539530da8e968bf0/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-1028551-0/tmpqc2b9a_9.nix --argstr attrs-path /home/emin/.cache/nixpkgs-review/rev-f563a95e8aa4dd3ed2a222bd539530da8e968bf0/attrs.nix
this derivation will be built:
  /nix/store/lb8wgrw2pb6d8wf7nhjbffplikzmq816-review-shell.drv
review-shell> building '/nix/store/lb8wgrw2pb6d8wf7nhjbffplikzmq816-review-shell.drv'
review-shell> Running phase: buildPhase
┏━ Dependency Graph:
┃ ✔ review-shell 
┣━━━ Builds         
┗━ ∑ ⏵ 0 │ ✔ 1 │ ⏸ 0 │ Finished at 22:19:04 after 0s
--------- Report for 'x86_64-linux' ---------
1 package built:
add-determinism


$ /etc/profiles/per-user/emin/bin/nom-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/emin/.cache/nixpkgs-review/rev-f563a95e8aa4dd3ed2a222bd539530da8e968bf0/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-1028551-0/tmpqc2b9a_9.nix --argstr attrs-path /home/emin/.cache/nixpkgs-review/rev-f563a95e8aa4dd3ed2a222bd539530da8e968bf0/attrs.nix --nix-path 'nixpkgs=/home/emin/.cache/nixpkgs-review/rev-f563a95e8aa4dd3ed2a222bd539530da8e968bf0/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1028551-0/tmpuv04s0cn' /nix/store/4vabki9q1bm73xzlr9rdl010wj9r3kqx-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
this path will be fetched (1.09 MiB download, 6.91 MiB unpacked):
  /nix/store/c3ym86hnrsh03k11mhbvvcw7f0y403vr-bash-interactive-5.2p37
copying path '/nix/store/c3ym86hnrsh03k11mhbvvcw7f0y403vr-bash-interactive-5.2p37' from 'https://cache.nixos.org'

[nix-shell:~/.cache/nixpkgs-review/rev-f563a95e8aa4dd3ed2a222bd539530da8e968bf0]$
```
