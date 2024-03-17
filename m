From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proton-ge-bin: init at 9-1, nixos/steam: use steamcompattool output for extraCompatPackages
Date: Sun, 17 Mar 2024 19:37:52 +0000
Message-ID: <296009.c2002592127@nixpkgs.nixlore.dev>
In-Reply-To: <296009@nixpkgs.nixlore.dev>
References: <296009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296009#issuecomment-2002592127
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you restart steam afterwards? the module does add an environment variable to the wrapper, that is picked up by steam afterwards.
You might want to check the eviron of a steam pid in /proc to check if those are set correctly.

Otherwise you could check the steam-wrapper.sh it should contain 
```
STEAM_EXTRA_COMPAT_TOOLS_PATHS='/nix/store/sfksnvird46l09bxs2b0inf3c6hkicjw-proton-ge-bin-GE-Proton9-1-steamcompattool/'
```
right before  `exec steam "$@"`
