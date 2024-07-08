From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: fix fish completions
Date: Mon, 08 Jul 2024 03:10:13 +0000
Message-ID: <325383.c2212898425@nixpkgs.nixlore.dev>
In-Reply-To: <325383@nixpkgs.nixlore.dev>
References: <325383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325383#issuecomment-2212898425
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It currently only works for me if python3 is globally installed, otherwise I get the following error:
```console
 fastfetch -The program 'python3' is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixpkgs.python3.out
  nix-env -iA nixpkgs.python39.out
  nix-env -iA nixpkgs.python39Full.out
  nix-env -iA nixpkgs.python3Minimal.out
  nix-env -iA nixpkgs.python312.out
  nix-env -iA nixpkgs.jupyter-all.out
  nix-env -iA nixpkgs.python3Full.out
  nix-env -iA nixpkgs.python313Full.out
  nix-env -iA nixpkgs.python312Full.out
  nix-env -iA nixpkgs.python310Full.out
  nix-env -iA nixpkgs.python313.out
  nix-env -iA nixpkgs.jupyter.out
  nix-env -iA nixpkgs.python310.out
  nix-env -iA nixpkgs.ihaskell.out
  nix-env -iA nixpkgs.graalvmCEPackages.graalpy.out

Or run it once with:
  nix-shell -p python3.out --run 'python3 ...'
  nix-shell -p python39.out --run 'python3 ...'
  nix-shell -p python39Full.out --run 'python3 ...'
  nix-shell -p python3Minimal.out --run 'python3 ...'
  nix-shell -p python312.out --run 'python3 ...'
  nix-shell -p jupyter-all.out --run 'python3 ...'
  nix-shell -p python3Full.out --run 'python3 ...'
  nix-shell -p python313Full.out --run 'python3 ...'
  nix-shell -p python312Full.out --run 'python3 ...'
  nix-shell -p python310Full.out --run 'python3 ...'
  nix-shell -p python313.out --run 'python3 ...'
  nix-shell -p jupyter.out --run 'python3 ...'
  nix-shell -p python310.out --run 'python3 ...'
  nix-shell -p ihaskell.out --run 'python3 ...'
  nix-shell -p graalvmCEPackages.graalpy.out --run 'python3 ...'
/etc/profiles/per-user/iynaix/share/fish/vendor_completions.d/fastfetch.fish (line 57): 
string match -r -a -g "^###> ?(.*)" < (status -f) | string collect | python3 | source
                                                                     ^~~~~~^
```
