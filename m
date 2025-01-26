From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: fix darwin SDK lookup
Date: Sun, 26 Jan 2025 10:02:12 +0000
Message-ID: <376427.c2614306835@nixpkgs.nixlore.dev>
In-Reply-To: <376427@nixpkgs.nixlore.dev>
References: <376427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376427#issuecomment-2614306835
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream already merged an according patch in https://github.com/ziglang/zig/pull/22611 so we can apply https://github.com/ziglang/zig/commit/92b20e42162675d35ffd27845e66b0f9213c00c2.patch for Zig <0.14 instead of doing the substitution in postPatch.

While `xcrun` is part of the darwin stdenv, `xcode-select` is not, so I will add the `xcbuild` package to the setup hook's propagated build inputs.
