From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: disable JS test suite on Darwin
Date: Tue, 16 Jul 2024 11:33:49 +0000
Message-ID: <325844.c2230668802@nixpkgs.nixlore.dev>
In-Reply-To: <325844@nixpkgs.nixlore.dev>
References: <325844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325844#issuecomment-2230668802
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A separate derivation would be nice, considering how slow the build is already. If you want to PR a less blunt fix I’m happy to review and test it, but I’m not sure I have the cycles to actively make the changes myself right now. Obviously avoiding the rebuild at all would be preferable to making the checks slower, but I couldn’t really figure out what was going on.

The 22 test suite will also separate need fixes for Python 3.12, by the way. There was a warning about calling `fork` in a multi‐threaded program triggering on a test helper script that didn’t seem to spawn threads at all, probably because macOS system libraries like to spawn threads in the background and 3.12 added that warning.
