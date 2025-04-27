From: "bmwagner18" <bmwagner18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snander: init at 1.7.8
Date: Sun, 27 Apr 2025 01:53:30 +0000
Message-ID: <401003.c2832879961@nixpkgs.nixlore.dev>
In-Reply-To: <401003@nixpkgs.nixlore.dev>
References: <401003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401003#issuecomment-2832879961
X-GitHub-Login: bmwagner18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I added the update script. Is there a way to test it?
>
> you can run `nix-shell -p nix-update --run "nix-update snander"`, which is what `nix-update-script` does automatically.

The author of this project uses `v.<major>.<minor>.<patch>` for their versions and this seems to break nix-update because it finds version `.1.7.8`. I tried to fix it with the `--version-regex` argument in nix-update but to no avail.

`passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex='v.(.*)'" ]; };`
