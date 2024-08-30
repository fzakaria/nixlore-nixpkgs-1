From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-dotnet-module: reintroduce tmpdir fix
Date: Fri, 30 Aug 2024 13:50:40 +0000
Message-ID: <338377.c2321327804@nixpkgs.nixlore.dev>
In-Reply-To: <338377@nixpkgs.nixlore.dev>
References: <338377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338377#issuecomment-2321327804
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current Nix version 2.18 indeed sets `TMPDIR` to `/tmp` (introduced in https://github.com/NixOS/nix/pull/10883), but all previous Nix versions set `TMPDIR` to `/run/user/...`.
I think we should keep the tmpdir fix until newer Nix versions are widely used.
The error this prevents is annoying to debug and to work around.
