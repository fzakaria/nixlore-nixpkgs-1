From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] babashka: 1.3.186 -> 1.3.188, buildGraalNativeImage: remove NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION
Date: Mon, 22 Jan 2024 13:41:44 +0000
Message-ID: <282901.r1836498249@nixpkgs.nixlore.dev>
In-Reply-To: <282901@nixpkgs.nixlore.dev>
References: <282901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282901#pullrequestreview-1836498249
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Is this PR missing something? Because I am not seeing the removal of `NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION`.

But anyway, this will not work because we depend in `NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION` for the `NIX_*` that we will pass to the build environment and GraalVM will ignore without `NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION`. It may work in Linux in some cases but definitely will not work in Darwin because we need to pass macOS libraries via `NIX_LD_FLAGS`.
