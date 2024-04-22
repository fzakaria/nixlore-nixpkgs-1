From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.unstable: build from master, re-init at 2.22.0.pre20240321_6fd2f42c
Date: Mon, 22 Apr 2024 17:57:45 +0000
Message-ID: <305951.c2070446416@nixpkgs.nixlore.dev>
In-Reply-To: <305951@nixpkgs.nixlore.dev>
References: <305951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305951#issuecomment-2070446416
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we use a different attribute, e.g. `nixVersions.git`? OTOH unstable Nix is already insufficiently stable for nixpkgs, so I'm not sure if that even makes a different currently 🤷

I think it should be `nixVersions.git`, because people already have certain expectations of `nixVersions.unstable` (it being the latest Nix release) and we shouldn't violate that. Perhaps `unstable` could be renamed to `latest[Release]` to make that expectation align more with the name.

> For that attribute, breaking backports are OK to me. Otherwise, we'll need to remove this from every stable nixpkgs.

I don't think we need to backport such updates at all. Interested people should use the unstable channel for frequent updates already. There's not much to be gained from backporting this imo.
