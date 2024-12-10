From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Tue, 10 Dec 2024 20:47:15 +0000
Message-ID: <335647.c2532853130@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#issuecomment-2532853130
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron I think you can run this:
```
nix-eval-jobs --workers <replaceme> --force-recurse --flake .#legacyPackages.x86_64-linux.nixosTests --force-recurse
```
Replace `replaceme` with: maximum_ram_usage / 4GB

It's not perfect because it won't cover modules without tests into account, but it is a start.
