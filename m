From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.11.5 -> 0.12.1
Date: Wed, 05 Mar 2025 15:13:01 +0000
Message-ID: <375043.c2701228804@nixpkgs.nixlore.dev>
In-Reply-To: <375043@nixpkgs.nixlore.dev>
References: <375043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375043#issuecomment-2701228804
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. I reviewed the new upstream changes and they look okay as well: [brailcom/speechd@0.12.0-rc4...0.12.0](https://github.com/brailcom/speechd/compare/0.12.0-rc4...0.12.0)
> 
> I also finally gotten around to testing it. Unfortunately, it appears that it causes a regression compared to `HEAD^^^` with Orca in GNOME VM. The following is logged into the console upon enabling _Screen Reader_ in the _accessibility menu_: […]

I finally got around to this @jtojnar. I reproduced the error message by running `orca -s` on my Linux machine (which pulls in the updated `speechd` package/module from this PR) and then used `orca -s --debug` to see what's going on.

I'm not too familiar with `systemd` and how it is handled in NixOS (I'm mostly on Darwin), but the problem seems to be that the [socket user service](https://github.com/brailcom/speechd/blob/0.12.0/speech-dispatcher.socket) is not enabled. Indeed, after manually starting it via `systemctl start --user speech-dispatcher.socket`, the above `orca -s` works. I was originally under the impression that adding `speechd` to `systemd.packages` would enable the user service, but that [seems not to be true](https://nixos.org/manual/nixos/stable/#sect-nixos-systemd-nixos) (at least not for user services)?

@jtojnar: How do NixOS modules usually enable upstream user service files added via `systemd.packages`? I assume something like [this example](https://github.com/NixOS/nixpkgs/blob/4f48368f11e7329735ab76d890f18f8d4be3f60f/nixos/modules/services/web-servers/static-web-server.nix#L55-L63)? I tested this locally by adding
```nix
systemd.user.sockets.speech-dispatcher.wantedBy = [ "sockets.target" ];
```
to the `speechd` NixOS module and it works for me.

Edit: I updated the PR with the above code snippet (and squashed the third commit into the second).
