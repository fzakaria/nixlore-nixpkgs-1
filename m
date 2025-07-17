From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.zarr: 2.18.7 -> 3.1.0
Date: Thu, 17 Jul 2025 07:56:22 +0000
Message-ID: <373248.c3083018873@nixpkgs.nixlore.dev>
In-Reply-To: <373248@nixpkgs.nixlore.dev>
References: <373248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373248#issuecomment-3083018873
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few updates: 

- We have now zarr 3.1.0
- Only 2 dependent packages are waiting for upstream to support zarr 3.x - top comment of PR was updated accordingly.
- I added `numcodecs_0_15` and `zarr_2` derivations, that should be useful if someone insists not to update to zarr 3.x, by using an overlay - please give me feedback on the idea if you can.
- Along with the above, I'm considering to mark as broken the 2 dependent packages that don't support yet zarr 3.x, depending on the zarr version, and hence people will be able to build them with the same overlay that downgrades both `numcodecs_0_15` and `zarr_2`. What do you think?
