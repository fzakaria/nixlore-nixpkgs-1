From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.12.5 -> 3.13.19, refactor
Date: Fri, 12 Jan 2024 10:20:37 +0000
Message-ID: <280465.c1888822335@nixpkgs.nixlore.dev>
In-Reply-To: <280465@nixpkgs.nixlore.dev>
References: <280465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280465#issuecomment-1888822335
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could go back to manually fetching all the submodules we know we want to vendor, I guess, but that also doesn't feel great.

Yeah, it wasn't great, really. We could also work on packaging the remaining submodules and just override their versions in this derivation.

vkroots is a low-hanging fruit here. reshade doesn't have CMake configs or pkg-config manifests, so we would be stuck with using the vendored version. Using our packaged SPIRV-Headers would need some changes in Gamescope.
