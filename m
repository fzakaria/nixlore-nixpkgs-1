From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] legcord: init at 1.0.1, armcord: remove, add throw with migration details
Date: Fri, 11 Oct 2024 22:41:27 +0000
Message-ID: <347988.c2408205833@nixpkgs.nixlore.dev>
In-Reply-To: <347988@nixpkgs.nixlore.dev>
References: <347988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347988#issuecomment-2408205833
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       … while evaluating attribute 'buildPhase' of derivation 'legcord-1.0.0'

         at /home/emily/.cache/nixpkgs-review/pr-347988/nixpkgs/pkgs/by-name/le/legcord/package.nix:31:3:

           30|
           31|   buildPhase = ''
             |   ^
           32|     runHook preBuild

       error: attribute 'dist' missing

       at /home/emily/.cache/nixpkgs-review/pr-347988/nixpkgs/pkgs/by-name/le/legcord/package.nix:38:26:

           37|       --dir \
           38|       -c.electronDist="${electron_32.dist}" \
             |                          ^
           39|       -c.electronVersion="${electron_32.version}"
```

Not quite sure what’s going on there (source vs. binary package difference?).
