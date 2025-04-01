From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove some unused patches files
Date: Tue, 01 Apr 2025 11:42:07 +0000
Message-ID: <394746.rc2022689353@nixpkgs.nixlore.dev>
In-Reply-To: <394746.rc2022080576@nixpkgs.nixlore.dev>
References: <394746@nixpkgs.nixlore.dev> <394746.rc2022080576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394746#discussion_r2022689353
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/patches/aw-watcher-vim/program_paths.patch b/pkgs/applications/editors/vim/plugins/patches/aw-watcher-vim/program_paths.patch

That patch is not unused
```nix
error:
       … while evaluating attribute 'vimPlugins.aw-watcher-vim'
         at /home/perchun/.cache/nixpkgs-review/pr-394746/nixpkgs/lib/attrsets.nix:983:20:
          982|     value:
          983|     { inherit name value; };
             |                    ^
          984|

       … while evaluating attribute 'broken'
         at /nix/store/xklz2pbhp3758b10pypglhaaij2aa13l-nixpkgs-review-3.2.0/lib/python3.12/site-packages/nixpkgs_review/nix/evalAttrs.nix:45:26:
           44|         lib.nameValuePair (if output == "out" then name else "${name}.${output}") {
           45|           inherit exists broken;
             |                          ^
           46|           path = if !broken then maybePath.value else null;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: getting status of '/home/perchun/.cache/nixpkgs-review/pr-394746/nixpkgs/pkgs/applications/editors/vim/plugins/patches/aw-watcher-vim/program_paths.patch': No such file or directory
```
unsure why eval didn't catch this
