From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] karakeep: module tweaks and added module test
Date: Mon, 09 Jun 2025 04:39:13 +0000
Message-ID: <412414.c2954609200@nixpkgs.nixlore.dev>
In-Reply-To: <412414@nixpkgs.nixlore.dev>
References: <412414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412414#issuecomment-2954609200
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for quite a big commit. It might be good to check the diff ignoring whitespace since indentation changed. Some notes:

DATA_DIR is protected as it is set to read-only:

```
error: The option `nodes.karakeep_server.services.karakeep.extraEnvironment.DATA_DIR' is read-only, but it's set multiple times. Definition values:
- In `/nix/store/AAA-source/nixos/modules/services/web-apps/karakeep.nix': "/var/lib/karakeep"
- In `/nix/store/AAA-source/nixos/tests/web-apps/karakeep.nix': "/something/else"
```

environmentFile is now deprecated properly, it gives a warning but still works (by turning the value into a list and assigning to environmentFiles):

```
evaluation warning: The option `services.karakeep.environmentFile' defined in `/nix/store/AAA-source/nixos/tests/web-apps/karakeep.nix' has been changed to `services.karakeep.environmentFiles' that has a different type. Please read `services.karakeep.environmentFiles' documentation and update your configuration accordingly.
```
