From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/devpi-server: init
Date: Fri, 19 Apr 2024 17:01:11 +0000
Message-ID: <305286.rc1572668659@nixpkgs.nixlore.dev>
In-Reply-To: <305286.patch.52e0ad744d55@nixpkgs.nixlore.dev>
References: <305286@nixpkgs.nixlore.dev> <305286.patch.52e0ad744d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305286#discussion_r1572668659
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/devpi-server.nix b/nixos/tests/devpi-server.nix
> @@ -0,0 +1,35 @@
> +import ./make-test-python.nix ({ pkgs, ...}:

Don't forget to also bind your NixOS test to the devpi-server package:

```nix
  passthru.tests.devpi-server = nixosTests.devpi-server;
```

in pkgs/development/tools/devpi-server/default.nix
