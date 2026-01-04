From: "nbrr" <nbrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine won't work with Cuda
Date: Sun, 04 Jan 2026 00:21:14 +0000
Message-ID: <305891.c3707474398@nixpkgs.nixlore.dev>
In-Reply-To: <305891@nixpkgs.nixlore.dev>
References: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-3707474398
X-GitHub-Login: nbrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still having cuda issues with NixOS 25.11. I managed thanks to @danilevy1212's snippet.
```nix
  package = pkgs.sunshine.override {
    cudaSupport = true;
    cudaPackages = pkgs.cudaPackages; # <-- I needed this bit
  };
```
