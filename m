From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP x64 darwin default to sdk 11
Date: Mon, 01 Jul 2024 23:59:56 +0000
Message-ID: <323679.c2201468028@nixpkgs.nixlore.dev>
In-Reply-To: <323679@nixpkgs.nixlore.dev>
References: <323679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323679#issuecomment-2201468028
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i still don't understand how this change conflicts with a sdk refactor that has not started. IIRC, when this change was proposed in late march by annalee the sdk refactor that was going to use gcc as a point of reference was still right around the corner.

most of what this change is doing is changing `stdenv.isDarwin && stdenv.isx86_64` into `stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "11"`, or at least that is the idea, so a modification to set darwinSdkVersion in lib/systems/default.nix will change the default sdk.

these changes could go into master today with xnu refactor and dropping the  cc-wrapper and lib/systems/default.nix change and cause 0 rebuilds. i don't see how that would conflict with a future sdk refactor either.

nonetheless, i don't want to spend time on a change that is going nowhere so closing.
