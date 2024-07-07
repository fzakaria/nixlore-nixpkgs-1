From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Defining variables with default values in package arguments can lead to problems
Date: Sun, 07 Jul 2024 13:16:09 +0000
Message-ID: <309892.c2212447383@nixpkgs.nixlore.dev>
In-Reply-To: <309892@nixpkgs.nixlore.dev>
References: <309892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309892#issuecomment-2212447383
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we have an unfortunate example now: https://github.com/NixOS/nixpkgs/pull/324199 uses `sources? callPackage ./sources.nix`, which broke @flokli 's configuration (which includes `sources` as a top-level attribute). This is reverted in https://github.com/NixOS/nixpkgs/pull/325242.

I didn't initially realize that top-level attributes introduced by users through overlays might also affect our compatibility.
