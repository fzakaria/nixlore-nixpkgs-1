From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.glance: "Server Stats" module is broken
Date: Wed, 19 Mar 2025 16:36:04 +0000
Message-ID: <391310.c2737323881@nixpkgs.nixlore.dev>
In-Reply-To: <391310@nixpkgs.nixlore.dev>
References: <391310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391310#issuecomment-2737323881
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if just adding:

```nix
ReadOnlyPaths = [
  "/proc/filesystems"
  "/proc/stats"
];
```

in the systemd definition (`nixos/modules/services/web-apps/glance.nix`) would fix the issue. Do you mind testing if it does?
