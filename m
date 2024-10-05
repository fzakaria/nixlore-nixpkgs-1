From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Sat, 05 Oct 2024 21:10:42 +0000
Message-ID: <346043.c2395198385@nixpkgs.nixlore.dev>
In-Reply-To: <346043@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#issuecomment-2395198385
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, these packages can of course be dropped later on, and in the case of packages that were already present like network_cmds, it probably makes sense to do so. I’m just worried about setting the precedent of trying to package all of these, especially when it means packaging entirely new ones with no clear use. We’re moving away from pretending to bother with source‐based frameworks, and thank god for that. I don’t want us to give ourselves more headaches than we have to for commands. I’d prefer to see fewer of these rather than more, when they aren’t required for builds and don’t add obvious concrete value.

Most of the horror is needed only for a few of the commands, I would support dropping commands that are intimately tied to the OS like `netstat` and `ifconfig`. I’m pretty sure it’s not possible to build the newest versions even if you use the 15.0 SDK with 15.0 private headers due to some of the constants simply not being defined anywhere.
