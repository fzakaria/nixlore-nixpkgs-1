From: "Mephist0phel3s" <Mephist0phel3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Added new Game pkg for War Thunder, an MMO tank/plane/warship simulator with a native linux client.
Date: Fri, 14 Feb 2025 09:46:37 +0000
Message-ID: <372991.c2658770013@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991#issuecomment-2658770013
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its tomorrow.
and a few weeks.
@Creative-Difficulty @wolfgangwalther
Just wanted to update that i haven't forgotten about this, quite the opposite in fact.
I took your criticism and advice to heart and ran with it.

Turns out trying to containerize this in a way that's still Nix pure BUT WT has write access to its install directory has been exceptionally challenging without offloading to users home directory.

The reason i decided against releasing as is with the fixed language, is after doing a few more tests but this time with uninstalls, the drv leaves behind up to 130~gb of shit on disk even if its nix garbage collected after removing from `environment.systemPackages` which is just sloppy coding.

Im working on using either tmpfs or buildFHSEnv to build the install directory in the store but purely, and not very successful as of yet, having the exact same issue with Devil Diffusion actually so solving one will solve both.

So im going to keep banging away until i manage a clean, proper, Nixified solution that isnt so sloppy.
In the meantime though, i really appreciate your kind words @Creative-Difficulty , it motivates me to know someone other than me will actually use this pkg.
So thank you.
Also, heres a script to pull and build my drv locally as is if you want to use it before i commit.
```
#!/run/current-system/sw/bin/bash
curl -L -O https://raw.githubusercontent.com/Mephist0phel3s/nixpkgs/refs/heads/nixos-24.11/pkgs/games/WarThunder/default.nix
mkdir wttemp
mv default.nix wttemp
cd wttemp
nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'
cd result/bin
exec ./acesx86_64
```
-Mephist0phel3s
