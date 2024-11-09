From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Sat, 09 Nov 2024 04:06:54 +0000
Message-ID: <345140.c2466034206@nixpkgs.nixlore.dev>
In-Reply-To: <345140@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#issuecomment-2466034206
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably has to do with how the wrapper works. Try using this set of `buildInputs`:

```nix
buildInputs = with pkgs; [
  pkgs.R
  pkgs.rPackages.httr
  positron-bin
];
```
At least on NixOS, I get a working positron + and R installation with the one package.

@shriv if you're still having issues on MacOS, I'll try to take a look in a VM if I can.
