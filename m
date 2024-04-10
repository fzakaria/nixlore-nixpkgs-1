From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `hardware.sane.dsseries.enable` prompts for wrong package name for unfree predicate
Date: Wed, 10 Apr 2024 14:38:46 +0000
Message-ID: <303116.c2047739844@nixpkgs.nixlore.dev>
In-Reply-To: <303116@nixpkgs.nixlore.dev>
References: <303116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303116#issuecomment-2047739844
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a broader issue with all unfree packages; you can see the same thing if you try to run `nix shell nixpkgs#obsidian`

It looks like the error message prints out the `name` attribute of the derivation, which is effectively `${pname}-${version}`, but `lib.getName` only returns the `${pname}` part.
