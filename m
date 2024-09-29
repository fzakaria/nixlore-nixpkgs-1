From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Sun, 29 Sep 2024 00:14:52 +0000
Message-ID: <345192.c2381032722@nixpkgs.nixlore.dev>
In-Reply-To: <345192@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#issuecomment-2381032722
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that `by-name` packages have to look like `callPackage ../by-name/ab/abcd args` and have to be derivations. With the current `pkgs/by-name/xe/xen` structure, it’s impossible to satisfy both.

With the `xenVersion` thing, you can even get fancy and make e.g. `pkgs/by-name/xe/xen_4_18-slim/package.nix` be `{ xen }: xen.override { xenVersion = "4.18"; xenSlim = true; }` if you really don’t want any `all-packages.nix` entries.
