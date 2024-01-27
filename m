From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Sat, 27 Jan 2024 13:05:08 +0000
Message-ID: <284010.c1913151529@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1913151529
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably add `CoreMedia` and try again?

Indeed that helped !

It now fails with:
```
cargo:rerun-if-changed=./src/platform/mac/shaders.metal

--- stderr
Failed to run rustfmt: cannot find binary path (non-fatal, continuing)
metal shader compilation failed:
/nix/store/c70whv4m822qpi47pfdrclx0q9i4dcnf-xcrun/bin/xcrun: line 42: exec: metal: not found
```

It looks like `darwin.apple_dsk.frameworks.Metal` does not provide the requested `metal` binary.
