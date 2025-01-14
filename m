From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: use correct cross golang cross compiler
Date: Tue, 14 Jan 2025 01:18:40 +0000
Message-ID: <373364.r2548365877@nixpkgs.nixlore.dev>
In-Reply-To: <373364@nixpkgs.nixlore.dev>
References: <373364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373364#pullrequestreview-2548365877
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

got confused with the pkg sets being so heavily nested, apologies.

yes, `go.GOOS` and such aren't spliced, and refer to the os/architecture that a `go` compiler built for the host platform would produce binaries for (i.e. the "target"); we want to just use `pkgsBuildHost.go` everywhere in this file so as to use the OS/Arch of the host -- not the target. that's exactly how `buildGoModule` [deals with this](https://github.com/NixOS/nixpkgs/blob/fe75cd046882ca9b1d0647e1dd641583724051d9/pkgs/top-level/all-packages.nix#L11010-L11012) too.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
