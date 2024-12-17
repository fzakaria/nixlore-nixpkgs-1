From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus 6.8: CSM boot broken
Date: Tue, 17 Dec 2024 04:45:15 +0000
Message-ID: <365696.c2547497213@nixpkgs.nixlore.dev>
In-Reply-To: <365696@nixpkgs.nixlore.dev>
References: <365696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365696#issuecomment-2547497213
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're probably missing the necessary firmware in the linkfarm for the firmware https://github.com/NixOS/nixpkgs/blob/948a31b4b765c01f485c05bdeb12b2197f440d5a/nixos/modules/virtualisation/incus.nix#L84

OVMF doesn't support CSM afaik. We have SeaBIOS in tree but I'm not sure if upstream supports it. If they do we need to figure out the file names they look for and add it to the linkfarm.
