From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Wed, 02 Apr 2025 21:41:41 +0000
Message-ID: <393359.c2773802947@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2773802947
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We talked about it some more in the Nix team meeting and with @emilazy on Matrix, and we agreed to this compromise:

- 2.28 and 25.05 has the monolithic build
- Other versions (2.29, git, perhaps alt for 2.28 (not the default)) on 25.05 use componentized build
- all (new enough) for Nixpkgs `master` after 25.05 uses the componentized build

This keeps the work continuing on the componentized build (e.g. I just merged https://github.com/NixOS/nixpkgs/pull/394957) while ensuring the componentized build, while existing in-tree, is not "load baring" in Nixpkgs 25.05 (as the default Nix version does not use it).
