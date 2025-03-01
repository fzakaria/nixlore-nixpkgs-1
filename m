From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: fix splicing for rust hooks
Date: Sat, 01 Mar 2025 18:57:39 +0000
Message-ID: <369424.c2692366602@nixpkgs.nixlore.dev>
In-Reply-To: <369424@nixpkgs.nixlore.dev>
References: <369424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369424#issuecomment-2692366602
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, that the removal of `setEnv` is the issue. Either needs to be added back in, or we override `buildPhase` for helix with `rust.envVars.setEnv` like a few other packages are doing.
