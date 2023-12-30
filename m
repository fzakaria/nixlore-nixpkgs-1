From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `julia.withPackages` fails to build environment
Date: Sat, 30 Dec 2023 20:57:28 +0000
Message-ID: <277410.c1872605474@nixpkgs.nixlore.dev>
In-Reply-To: <277410@nixpkgs.nixlore.dev>
References: <277410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277410#issuecomment-1872605474
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `ImageView` problem is due to the upstream `Gtk.jl` issue where it can't precompile in a headless environment, as discussed originally in #225513. It's also mentioned in the [docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/julia.section.md#arguments-julia-withpackage-arguments). The workaround is to use `precompile = false`.

Maybe we could open a Nixpkgs issue to track the upstream issue, but I view this primarily as an upstream problem.
