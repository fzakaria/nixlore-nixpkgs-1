From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: drop libssh2 from the bootstrap
Date: Sun, 31 Dec 2023 15:07:51 +0000
Message-ID: <276762.c1872971070@nixpkgs.nixlore.dev>
In-Reply-To: <276762@nixpkgs.nixlore.dev>
References: <276762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276762#issuecomment-1872971070
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe `curlMinimal` should not support SCP by default? It certainly feels surprising to me.

Probably not for a few reasons:

1. Changing the default is technically a breaking change. This seems theoretical because it would require users to be using curlMinimal for its SCP support, but it’s possibly they may; hence technically a breaking change.
2. `curl` is defined as an override of `curlMinimal`. Changing the default for `curlMinimal` affects `curl`.

The latter in particular requires either duplicating the condition for enabling SCP in `all-packages.nix`, which is probably not the right approach, or redefining `curlMinimal` from `curl` instead of the other way around.

I tried the latter approach locally, but it results in an infinite recursion in the Darwin stdenv bootstrap because the bootstrap defines `curl` as `super.curlMinimal`. Fixing it requires duplicating the `curlMinimal` definition in the bootstrap.

Just changing the override in the Darwin stdenv bootstrap is the least invasive change to drop libssh2 from it. If Darwin is ever able to drop curl completely from the bootstrap, then it might be worth revisiting how `curl` is defined. For now, I’d prefer to keep the change localized to the bootstrap.
