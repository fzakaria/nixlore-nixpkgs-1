From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter332: build apk failure
Date: Fri, 09 May 2025 08:32:18 +0000
Message-ID: <405381.c2865650028@nixpkgs.nixlore.dev>
In-Reply-To: <405381@nixpkgs.nixlore.dev>
References: <405381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405381#issuecomment-2865650028
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added it like that : 
```nix
postInstall = (prevAttrs.postInstall or "") + ''
                mkdir -p $out/bin/cache
                touch $out/bin/cache/engine.realm
              '';
```
It seems to fixe the problem! 
I am facing other issues then, but may probably be due to packages I use, so I'll come back if I manage to get it compiling.
