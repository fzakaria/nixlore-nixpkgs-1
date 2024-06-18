From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-js-debug: init at 1.90.0
Date: Tue, 18 Jun 2024 20:48:22 +0000
Message-ID: <305824.c2176946132@nixpkgs.nixlore.dev>
In-Reply-To: <305824@nixpkgs.nixlore.dev>
References: <305824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305824#issuecomment-2176946132
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zeorin: building the package fails for me as I mentioned in [#305824 (comment)](https://github.com/NixOS/nixpkgs/pull/305824#discussion_r1631964066). I don't understand why it works for you and @SuperSandro2000.

I've got a fix PR up here: https://github.com/NixOS/nixpkgs/pull/320877.

The reason it was working for me is because in the process of creating my PR, I had realised `buildNpmPackage`'s underlying `npmDeps` derivation, which is a *fixed-output* derivation. `npmDeps` (unless provided) is a `fetchNpmDeps` derivation which involves `npmConfigHook`, which inherits the `postPatch` hook, but not `nativeBuildInputs`, and thus will not have `jq` in its path. However, if it had already been realised before (such as when I was trying out `lib.getExe jq`), even a forced rebuild of `vscode-js-debug` itself wouldn't trigger a rebuild of its `npmDeps` unless the `npmDepsHash` had actually changed.

I was wary of using `lib.getExe jq` since `jq` is a build time dependency and not a runtime dependency, meaning that `nativeBuildInputs` is traditionally the correct place to add it. Using `lib.getExe jq` is, from a cross-compilation perspective, equivalent to adding a dependency to `buildInputs`, which is more appropriate for runtime dependencies.

When I created this initial PR, I was not aware of `buildPackages`, the use of which allows me to be sure that the `jq` we use is appropriate for a build time dependency.
