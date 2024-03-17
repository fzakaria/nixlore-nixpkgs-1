From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw: 3.3.10 -> 3.4
Date: Sun, 17 Mar 2024 23:10:11 +0000
Message-ID: <293296.c2002651073@nixpkgs.nixlore.dev>
In-Reply-To: <293296@nixpkgs.nixlore.dev>
References: <293296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293296#issuecomment-2002651073
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you run from the branch directly with this expression (and `nix run -f <file>.nix`)? this is what works locally for me (note: this should only require building glfw, not all of prism)
```
let
  nixpkgs = builtins.fetchTarball {
    url = "https://github.com/getchoo/nixpkgs/archive/59f29ad755ff471b94ab65ec433f4665c120c41b.tar.gz";
    sha256 = "19p0y0ib7ds4ligrrsaf32yv55zgqjz36s0kidm2iyk8i074ivhm";
  };

  overlay = final: prev: {
    prismlauncher = prev.prismlauncher.override { glfw = final.glfw-wayland; };
  };
in
  (import nixpkgs {
    system = builtins.currentSystem;
    config = { };
    overlays = [ overlay ];
  })
  .prismlauncher
```
this could also be a difference in desktop and graphics driver, though. it works great with gnome and plasma 6 on nvidia 550.54.14 - which is probably one of the larger edge cases - so i'd be surprised if it's broken anywhere else
