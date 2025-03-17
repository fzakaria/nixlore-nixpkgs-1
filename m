From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: fix eval on Nix 2.3
Date: Mon, 17 Mar 2025 19:53:01 +0000
Message-ID: <390740.r2691823471@nixpkgs.nixlore.dev>
In-Reply-To: <390740@nixpkgs.nixlore.dev>
References: <390740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390740#pullrequestreview-2691823471
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested with `nix-shell -p nix_2_3`, it seems to indeed fix the build failure:

```
[nix-shell:~/nixpkgs]$ nix-build --version
nix-build (Nix) 2.3.18

[nix-shell:~/nixpkgs]$ nix-build -A godot
warning: unknown setting 'experimental-features'
warning: Nix search path entry 'nixpkgs' does not exist, ignoring
error: syntax error, unexpected '/', expecting ID or OR_KW or DOLLAR_CURLY or '"', at /home/sigmanificient/nixpkgs/pkgs/development/tools/godot/default.nix:10:23

[nix-shell:~/nixpkgs]$ git apply 390740.patch

[nix-shell:~/nixpkgs]$ nix-build -A godot
warning: unknown setting 'experimental-features'
warning: Nix search path entry 'nixpkgs' does not exist, ignoring
/nix/store/ahhwjx4md9spbg8mpfa06rbaqmki8gln-godot4-4.4-stable

[nix-shell:~/nixpkgs]$ 
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
