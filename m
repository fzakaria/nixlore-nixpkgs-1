From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix install names on Darwin
Date: Mon, 25 Nov 2024 14:33:26 +0000
Message-ID: <358079.r2458613936@nixpkgs.nixlore.dev>
In-Reply-To: <358079@nixpkgs.nixlore.dev>
References: <358079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358079#pullrequestreview-2458613936
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No worries, it’s pretty elaborate :) `master` is the new work‐in‐progress release that will become 25.05 in half a year; 24.11 is the upcoming release about to be cut, and 24.05 is the current stable release with about a month of support remaining. All of those have main branches for general work (`release-YY.MM` or `master`) and staging branches for things that cause mass rebuilds (`staging-YY.MM` or `staging`).

As I understand it, `staging-24.05` is where `ghostscript` is broken and needs a fix. So that’s where this PR is critical. However, you can see that we are still doing slightly different `install_name_tool` stuff on `master` and `release-24.11`:

* <https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/gh/ghostscript/package.nix>
* <https://github.com/NixOS/nixpkgs/blob/release-24.11/pkgs/by-name/gh/ghostscript/package.nix>

So we’d want a PR that applies the same basic change to `staging` (because of the number of rebuilds), and then we can automatically backport that to `staging-24.11`. (In general, we do a backporting workflow where we target the latest release with a problem, add a label for a backport to previous releases, and then get annoyed at the bot reporting a merge conflict and do it manually anyway. We don’t forward‐port changes, but in this case the backport would have had to have been manual anyway due to the divergence between the branches, so this is basically a preemptive backport.)

Hopefully that makes sense, and please ask if anything is still confusing! I’ve successfully built this on `aarch64-darwin` and `aarch64-linux`, so I’m going to merge this.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
