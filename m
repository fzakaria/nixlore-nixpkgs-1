From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ryujinx hangs intermittently during testing
Date: Wed, 21 Aug 2024 22:37:26 +0000
Message-ID: <325857.c2303205911@nixpkgs.nixlore.dev>
In-Reply-To: <325857@nixpkgs.nixlore.dev>
References: <325857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325857#issuecomment-2303205911
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I haven't seen this when building with `nix-build -A ryujinx`, but it seems to happen most times I build with `nixpkgs-review` which uses `nix build`.

I suspect there's a bug in the dotnet test infrastructure, or possibly in the ryujinx tests, where it's deadlocking due to improper I/O handling.
