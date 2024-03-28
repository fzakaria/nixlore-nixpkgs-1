From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Thu, 28 Mar 2024 18:27:17 +0000
Message-ID: <292115.c2025854419@nixpkgs.nixlore.dev>
In-Reply-To: <292115@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#issuecomment-2025854419
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then again. It'd be nicer for users if you could just take a peek at `/run/current-system/sw/share/wireplumber/scirpts` and everything relevant was in there (except for user local changes), I imagine. And `/run/current-system/sw/share` should be in `XDG_DATA_DIRS` by default anyways. Not quite sure how `share/wireplumber` currently ends up in `/run/current-system/sw` or how to add files to the that are preferred over those in the wireplumber package. Do I just chuck a package with them in `environment.systemPackages` with `lib.mkAfter` or `lib.mkOrder 1200` or something like that?
