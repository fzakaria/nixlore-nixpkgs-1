From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] av1an: 0.4.3 -> 0.4.4
Date: Fri, 31 Jan 2025 16:02:56 +0000
Message-ID: <370509.c2627693467@nixpkgs.nixlore.dev>
In-Reply-To: <370509@nixpkgs.nixlore.dev>
References: <370509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370509#issuecomment-2627693467
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> x86_64-darwin was previously failing in 0.4.3

Ok, can you then add
```nix
badPlatforms = [ 
  # symbol index out of range file '/private/tmp/nix-build-av1an-unwrapped-0.4.4.drv-0/rustcz0anL2/librav1e-ca440893f9248a14.rlib' for architecture x86_64
  "x86_64-darwin"
];
```
to `meta` please.

Do it in a separate commit before the update commit, so that we know that it was broken before.
