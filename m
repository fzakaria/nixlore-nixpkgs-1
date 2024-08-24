From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNS python package does not recognize dependencies
Date: Sat, 24 Aug 2024 01:01:53 +0000
Message-ID: <336766.c2307967877@nixpkgs.nixlore.dev>
In-Reply-To: <336766@nixpkgs.nixlore.dev>
References: <336766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336766#issuecomment-2307967877
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is what's happening: https://github.com/markqvist/Reticulum/blob/a1be97bd69e54ac10bdd90f82af1b50649b35b88/RNS/Utilities/rnodeconf.py#L3689

It's literally writing a script to file and then calling it. I thought about changing the shebang to use the Nixpkgs python3 version via `sed`, but I don't know how to also include the `pyserial` dependency as part of it.
