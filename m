From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: build test targets
Date: Tue, 21 Jan 2025 05:43:23 +0000
Message-ID: <374564.r2563524510@nixpkgs.nixlore.dev>
In-Reply-To: <374564@nixpkgs.nixlore.dev>
References: <374564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374564#pullrequestreview-2563524510
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> [In Meson 1.7, these will no longer be built by default](https://mesonbuild.com/Release-notes-for-1-7-0.html#test-targets-no-longer-built-by-default), so because we're running `meson test` with `--no-rebuild`, we need to build them before running the test. Doing this in `checkPhase` makes more sense than in `buildPhase`, because allows `buildPhase` to work without test-only dependencies, something we've had to work around in the past by adding options to packages to disable building the tests.
> 
> The `meson-test-prereq` target has been available since Meson 0.63.0 according to the documentation, so we can do this ahead of actually upgrading to Meson 1.7.0.

No knowledge of Nix, but this is the right change from a Meson perspective. Thanks for being proactive. :heart:

Reviewed-by: eli-schwartz <eli-schwartz@users.noreply.github.com>
