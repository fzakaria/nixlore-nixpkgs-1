From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/Technitium_DNS_Server:_=E2=80=9Caccess_denied?= =?utf-8?q?=E2=80=9D_at_/var/lib/technitium-dns-server?=
Date: Thu, 19 Jun 2025 01:26:53 +0000
Message-ID: <416320.c2986237772@nixpkgs.nixlore.dev>
In-Reply-To: <416320@nixpkgs.nixlore.dev>
References: <416320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416320#issuecomment-2986237772
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~There's no change in the module and it's working fine in my 25.05 system (though it was built 24.11, have impermanence and persisted the state directory, naturally), however `nixosTest.technitium-dns-server` fails on 25.05 release commit (8c727b29)...~~

~~I'm running a (painful due to potentially multiple local builds of stdenv) bisect between 24.11 and 25.05, see if I can find out which commit is causing this issue.~~

Compiling ghc llvm clang almost every bisect is just way too much for running a test then discard right away... I search around and found this PR: https://github.com/NixOS/nixpkgs/pull/383225 which fixes the problem. In the meantime you just do this in your configuration.nix:

```
systemd.services.technitium-dns-server.serviceConfig = {
        WorkingDirectory = lib.mkForce null;
        BindPaths = lib.mkForce null;
};
```
