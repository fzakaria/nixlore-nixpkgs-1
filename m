From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: try using XDG_RUNTIME_DIR if available
Date: Sat, 07 Jun 2025 12:01:24 +0000
Message-ID: <414231.c2952404989@nixpkgs.nixlore.dev>
In-Reply-To: <414231@nixpkgs.nixlore.dev>
References: <414231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414231#issuecomment-2952404989
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> macOS doesn't seem to have this env var

So I just checked this on my work laptop (macos 15.5) and it seems as if each user has its own `$TMPDIR` which means that the `tempfile.gettempdir()` call returns different things for each user mitigating the problem already.

Not very experienced in mac things, so correct me if this is something we can't rely on.

> Does it make sense to check if we are in the sandbox, and if not, just create the stuff in the working dir?

Hmm, any suggestions on how to check on whether we're in a sandbox though in a "cross-Nix" manner?

Existence of env-vars is also given in nix-shell/nix develop (and e.g. `NIX_BUILD_TOP` is a bad choice there since that's `/tmp` for `nix-shell` or a temporary prefix for `nix develop` which makes it impossible to re-use state easily when leaving and re-entering the dev shell).

Also, `/build` being `NIX_BUILD_TOP` is something that only holds true on Linux systems with a standard `sandbox-build-dir` setting.

Another way would be to keep the way I proposed to determine the temp dir, but use a prefix inside?
The prefix would have to be deterministic of course, so maybe something like `vmtest-{basename of dir}-{hash of cwd}` (with basename being there to make it somewhat discoverable)?

EDIT: otoh... Puck just reminded me that a check of NIX_BUILD_TOP and IN_NIX_SHELL should do.
