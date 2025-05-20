From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clash-verge-rev: fail to rebuild if set `programs.clash-verge.autoStart = true`
Date: Tue, 20 May 2025 14:59:53 +0000
Message-ID: <408632.c2894750330@nixpkgs.nixlore.dev>
In-Reply-To: <408632@nixpkgs.nixlore.dev>
References: <408632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408632#issuecomment-2894750330
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about this, this was caused by https://github.com/NixOS/nixpkgs/pull/407062.
It didn't occur to me that the module depends on the `.desktop` file name...

So the ideal solution would be to change the `name` value in this line to `Clash Verge`
https://github.com/NixOS/nixpkgs/blob/292fa7d4f6519c074f0a50394dbbe69859bb6043/nixos/modules/programs/clash-verge.nix#L39

However, (I have not tried this, only assuming, based on the nix code), this wouldn't work, since it has a whitespace in the filename, and the logic that registers it does not shell-escape the name value:
https://github.com/NixOS/nixpkgs/blob/32a95601163b1817da15eb835b61d7ef305ffb43/pkgs/build-support/make-startupitem/default.nix#L33

However, I believe the best solution we have for now is the renaming solution mentioned above.
I will open a PR.
