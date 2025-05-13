From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/eval: remove attrs step
Date: Tue, 13 May 2025 04:33:05 +0000
Message-ID: <406266.rc2085900167@nixpkgs.nixlore.dev>
In-Reply-To: <406266.patch.af6faf876022@nixpkgs.nixlore.dev>
References: <406266@nixpkgs.nixlore.dev> <406266.patch.af6faf876022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406266#discussion_r2085900167
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -241,7 +231,7 @@ jobs:
>        - name: Check out Nixpkgs at the base commit
>          uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
>          with:
> -          ref: ${{ needs.attrs.outputs.targetSha }}
> +          ref: ${{ needs.get-merge-commit.outputs.targetSha }}

I'm seeing errors in treefmt since this change:

```sh
$ git checkout 962836d4d0bdad936e973194a8935363f34a2678

$ nix-shell --run treefmt
2025/05/13 05:30:08 INFO using config file: /nix/store/00c6jmy52hl7llqdixcn8bivksjwd7jn-treefmt.toml
INFO formatter | keep-sorted: 2 file(s) processed in 3.449331ms
INFO formatter | editorconfig-checker[1]: 2 file(s) processed in 18.56834ms
ERRO formatter | actionlint: failed to apply with options '[]': exit status 1

.github/workflows/eval.yml:234:20: property "get-merge-commit" is not defined in object type {attrs: {outputs: {}; result: string}; process: {outputs: {targetrunid: string}; result: string}} [expression]
    |
234 |           ref: ${{ needs.get-merge-commit.outputs.targetSha }}
    |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
.github/workflows/get-merge-commit.yml:36:9: shellcheck reported issue in this script: SC2028:info:7:12: echo may not expand escape sequences. Use printf [shellcheck]
   |
36 |         run: |
   |         ^~~~

INFO formatter | keep-sorted: 2 file(s) processed in 5.704498ms
INFO formatter | editorconfig-checker[1]: 2 file(s) processed in 20.794323ms
traversed 47810 files
emitted 43088 files for processing
formatted 2 files (0 changed) in 1.158s
Error: formatting failures detected
```
