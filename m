From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 31 Jul 2024 15:39:27 +0000
Message-ID: <331150.c2260818199@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2260818199
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests pass if I keep the patch that replaces the bundled 7zz with ours.

This implies that maybe `NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR` isn't being checked by the tests and they're still looking for the bundled 7zz instead of the one on the PATH.

Either that, or I'm not setting the `NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR` build constant correctly.

Or perhaps the wrapper PATH isn't used when running the tests?

I still can't start the GUI, but the CLI commands seem to work. `--help` at least prints some output.

I haven't looked into patching/copying the `.desktop` files yet.
