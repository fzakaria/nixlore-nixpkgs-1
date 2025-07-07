From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 07 Jul 2025 11:08:00 +0000
Message-ID: <422272.c3044530680@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3044530680
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes to `either` I just pushed are:

- `getSubOptions` now uses `lib.recursiveUpdateUntil` so `either moduleA moduleB` where the two submodules define distinct options nested within the same key will work, e.g. `either (submodule [{options.foo.bar = mkOption { … }; }]) (submodule [{options.foo.qux = mkOption { … }; }])`
- `getSubOptions` now resolves conflicts in favor of the left type if both types define options
- `getSubModules` now returns the left type's submodules if both types define submodules (this affects `services.postgrey`)
- `substSubModules` similarly now substitutes the left type's submodules if both types define submodules
