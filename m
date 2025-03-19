From: "leoperegrino" <leoperegrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit's cdi not completing before docker.service leading to failing containers which require nvidia gpu on boot
Date: Wed, 19 Mar 2025 14:51:22 +0000
Message-ID: <353059.c2736930707@nixpkgs.nixlore.dev>
In-Reply-To: <353059@nixpkgs.nixlore.dev>
References: <353059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353059#issuecomment-2736930707
X-GitHub-Login: leoperegrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @ereslibre 
Is this resolved? I'm seeing that the fix is part of the [release notes](https://docs.docker.com/engine/release-notes/27/#bug-fixes-and-enhancements-2) and available in the v27.4 https://github.com/moby/moby/pull/49027#event-15523866474.

Unstable channel already has [docker v27.5.1](https://search.nixos.org/packages?channel=unstable&show=docker&from=0&size=50&sort=relevance&type=packages&query=docker) so if using something like:

```nix
  virtualisation.docker.package = pkgs-unstable.docker;
```

should I see the expected behaviour when rebooting? Because unfortunately, I'm not.
