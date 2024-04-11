From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixdoc: 3.0.2 -> 3.0.3
Date: Thu, 11 Apr 2024 11:24:45 +0000
Message-ID: <302990.c2049471406@nixpkgs.nixlore.dev>
In-Reply-To: <302990@nixpkgs.nixlore.dev>
References: <302990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302990#issuecomment-2049471406
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After bisecting, it turns out that this broken the Nixpkgs manual build on Hydra (discovered by @K900): https://hydra.nixos.org/build/255867451

This _should've_ been caught by the [Nixpkgs manual build workflow](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/manual-nixpkgs.yml), but it didn't because it only runs when `./doc` or `./lib` changes..

I'll revert
