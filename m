From: "bmwagner18" <bmwagner18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snander: init at 1.7.8
Date: Sun, 27 Apr 2025 03:36:28 +0000
Message-ID: <401003.c2832941346@nixpkgs.nixlore.dev>
In-Reply-To: <401003@nixpkgs.nixlore.dev>
References: <401003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401003#issuecomment-2832941346
X-GitHub-Login: bmwagner18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The author of this project uses `v.<major>.<minor>.<patch>` for their versions and this seems to break nix-update because it finds version `.1.7.8`. I tried to fix it with the `--version-regex` argument in nix-update but to no avail.
> > `passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex='v.(.*)'" ]; };`
>
> I believe you need to escape the `.`, like this: `"--version-regex='v\.(.*)'"`

Oh duh... I'm not super familiar with regex but obviously the '.' character is special in regex. I was able to get it to work and I've pushed an updated commit
