From: "BachErik" <BachErik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] norisk-client: init at 0.5.10
Date: Mon, 21 Oct 2024 17:01:27 +0000
Message-ID: <349304.c2427260382@nixpkgs.nixlore.dev>
In-Reply-To: <349304@nixpkgs.nixlore.dev>
References: <349304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349304#issuecomment-2427260382
X-GitHub-Login: BachErik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am doing this the first time, so I did:
```bash
bacherik@nixos  ~/Documents/nixpkgs   master  nixpkgs-review pr --print-result 349304
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/349304/head:refs/nixpkgs-review/1
$ git worktree add /home/bacherik/.cache/nixpkgs-review/pr-349304-1/nixpkgs 394fbdae02bdd42040715203423d0e0bac78e8a4
Preparing worktree (detached HEAD 394fbdae02bd)
Updating files: 100% (43722/43722), done.
HEAD is now at 394fbdae02bd xournalpp: 1.2.3 -> 1.2.4 (#350094)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/bacherik/.cache/nixpkgs-review/pr-349304-1/nixpkgs nixpkgs-overlays=/tmp/tmpd_jmn7a9 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff f4f40d5ebc40cd38526097280c3f839b91770bd7
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/bacherik/.cache/nixpkgs-review/pr-349304-1/nixpkgs nixpkgs-overlays=/tmp/tmpd_jmn7a9 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
1 package added:
noriskclient-launcher (init at 0.5.10)

warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user

$ nix build --file /nix/store/02nc48fjcip9bchnga0dwkxrqkryq4k3-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/bacherik/.cache/nixpkgs-review/pr-349304-1/nixpkgs nixpkgs-overlays=/tmp/tmpd_jmn7a9' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/bacherik/.cache/nixpkgs-review/pr-349304-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmpbyz3g4q_.nix --argstr attrs-path /home/bacherik/.cache/nixpkgs-review/pr-349304-1/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/349304

--------- Report for 'x86_64-linux' ---------
1 package built:
noriskclient-launcher

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 349304`

---
### `x86_64-linux`
<details>
<summary>:white_check_mark: 1 package built:</summary>
<ul>
<li>noriskclient-launcher</li>
</ul>
</details>


$ /nix/store/fpxbwqdma9rln9b6c21pz22famcvwsip-nix-2.24.9/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/bacherik/.cache/nixpkgs-review/pr-349304-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmpbyz3g4q_.nix --argstr attrs-path /home/bacherik/.cache/nixpkgs-review/pr-349304-1/attrs.nix --nix-path 'nixpkgs=/home/bacherik/.cache/nixpkgs-review/pr-349304-1/nixpkgs nixpkgs-overlays=/tmp/tmpd_jmn7a9' /nix/store/02nc48fjcip9bchnga0dwkxrqkryq4k3-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-349304-1]$
```
But I dont know how to execute the programm.
