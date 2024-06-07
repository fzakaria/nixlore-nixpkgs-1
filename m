From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.137.6 -> 0.141.2
Date: Fri, 07 Jun 2024 10:11:08 +0000
Message-ID: <317564.c2154528532@nixpkgs.nixlore.dev>
In-Reply-To: <317564@nixpkgs.nixlore.dev>
References: <317564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317564#issuecomment-2154528532
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We definitely need to change the derivation. Ideally we'd just run `script/bundle-linux` and then move the artifacts we want into `$out`. But that script also invokes cargo to actually perform the build, which I'm guessing won't work with the dependency vendoring nix does. We'll have to make some changes to the derivation for sure, maybe even to `buildRustPackage` (in order to build multiple top-level crates from the `source` workspace for the same nix package - zed and cli).

As for the .desktop file, we could use the .desktop.in file from the repo and just substitute the variables ourselves in the derivation.
