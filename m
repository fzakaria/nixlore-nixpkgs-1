From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nickel: mark as broken on aarch64-linux, cleanup
Date: Tue, 04 Mar 2025 06:58:43 +0000
Message-ID: <386758.c2696402451@nixpkgs.nixlore.dev>
In-Reply-To: <386758@nixpkgs.nixlore.dev>
References: <386758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386758#issuecomment-2696402451
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question: why using `meta.badPlatform` instead of `meta.broken` or `meta.platforms` ?

Good question!
- `meta.platforms` are the platforms that are officially supported upstream and that, theoretically, nixpkgs could/should support.
- `badPlatforms` are the elements of `platforms` where the package is not working, for some reason. It leads to a slightly clearer error message than `broken`.
- `broken` can be used to mark the package as broken according to other considerations than the platform itself (`!cudaSupport`, `true`, `lib.versionOlder foo.version 2.0`...)
