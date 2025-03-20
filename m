From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Drop netpbm as a nixos-test-driver dependency
Date: Thu, 20 Mar 2025 13:20:56 +0000
Message-ID: <391555.c2740440251@nixpkgs.nixlore.dev>
In-Reply-To: <391555@nixpkgs.nixlore.dev>
References: <391555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391555#issuecomment-2740440251
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @zupo, after i suggested to you to create this PR, i realizeed later that netpbm is needed by the screenshotting part of the driver.

It seems like this commit here https://github.com/NixOS/nixpkgs/commit/ab24b9495e8cf0fb6c079beea95d82eaba63e7e9 led to the situation. (CC @drupol) 

So i see the following possibilities:

- drop screenshotting on macOS (not good)
- fix the netpbm build
- find another package that implements functionality like `pnmtopng`, as that is the app that we need from netpbm
- or build netpbm without jbigkit (on macOS)
