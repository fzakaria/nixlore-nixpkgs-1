From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Thu, 26 Oct 2023 15:40:06 +0000
Message-ID: <263462.rc1373378206@nixpkgs.nixlore.dev>
In-Reply-To: <263462.patch.b3c1d8c9aea8@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev> <263462.patch.b3c1d8c9aea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#discussion_r1373378206
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/non-switchable-system.nix b/nixos/tests/non-switchable-system.nix
> @@ -0,0 +1,15 @@
> [...]
> +  nodes.machine = {
> +    system.switch.enable = false;
> +  };
> +
> +  testScript = ''
> +    machine.fail("test -e /run/current-system/bin/switch-to-configuration")
> +  '';
> +}

Nothing else to be tested?
Maybe test that your profile doesn't have `perl`? Or isn't it quite there yet?

[system.forbiddenDependenciesRegex](https://search.nixos.org/options?channel=23.05&show=system.forbiddenDependenciesRegex&from=0&size=50&sort=relevance&type=packages&query=forbidden)
