From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libiec61850: Add mbedtls support
Date: Tue, 15 Jul 2025 20:26:41 +0000
Message-ID: <403075.c3075443138@nixpkgs.nixlore.dev>
In-Reply-To: <403075@nixpkgs.nixlore.dev>
References: <403075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403075#issuecomment-3075443138
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was the darwin build working before? Or should I just restrict the package to `lib.platforms.linux`?

It does currently build on master: https://hydra.nixos.org/build/302585753

consider gating it behind a `enableMbedtls` flag defaulting to `!stdenv.hostPlatform.isDarwin`, with a comment about why
