From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Wed, 12 Jun 2024 01:17:43 +0000
Message-ID: <318552.r2111705349@nixpkgs.nixlore.dev>
In-Reply-To: <318552@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#pullrequestreview-2111705349
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

mainly recommending some structural changes to generic builder here, based on the [nvidia-x11](https://github.com/NixOS/nixpkgs/tree/e913ae340076bbb73d9f4d3d065c2bca7caafb16/pkgs/os-specific/linux/nvidia-x11) package - which i've found to be pretty great to work with as a user :)

this should help a bit with overriding and avoid any issues with the top level 2.x and 3.x builders overflowing the limited arguments of the current setup (i.e., if one package adds `postConfigure` currently, `generic.nix` would need to be updated to account for that. now though, it'll be used automatically)

edit: we should probably add this generic function to `passthru` as well
