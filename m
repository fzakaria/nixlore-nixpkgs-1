From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soft-serve systemd service cannot bind to ssh port 22
Date: Sun, 28 Jul 2024 00:16:09 +0000
Message-ID: <329384.c2254290830@nixpkgs.nixlore.dev>
In-Reply-To: <329384@nixpkgs.nixlore.dev>
References: <329384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329384#issuecomment-2254290830
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a bit more searching and found some info from a forgejo issue and its [pull](https://github.com/NixOS/nixpkgs/pull/306457#issuecomment-2123681417), it seems PrivateUsers is what is breaking it. Adding this override to the service fixes it
```nix
systemd.services.soft-serve.serviceConfig =
        let
          capNet = "CAP_NET_BIND_SERVICE";
        in {
            AmbientCapabilities = lib.mkForce capNet;
            CapabilityBoundingSet = lib.mkForce capNet;
            PrivateUsers = lib.mkForce false;
        };
```
