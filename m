From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jellyfin-ffmpeg
Date: Mon, 04 Nov 2024 10:37:39 +0000
Message-ID: <353600.c2454360049@nixpkgs.nixlore.dev>
In-Reply-To: <353600@nixpkgs.nixlore.dev>
References: <353600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353600#issuecomment-2454360049
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As others have commented on previous issues about this, this should have been solved by https://github.com/NixOS/nixpkgs/pull/353198 which just recently merged. The commit seems to have made it [to master, but not `nixos-unstable` yet](https://nixpk.gs/pr-tracker.html?pr=353198). Please be patient, once `nixos-unstable` (assuming you're on this channel) advances, you'll get the fix.

You have other options rather than waiting:
* Switch to an older revision of `nixos-unstable`. You'll get an older, working derivation of `jellyfin-ffmpeg`.
* Switch to `master` (you'll get this fix, but might need to rebuild other stuff, or something else might be broken)
* Switch to `nixos-unstable-small`, which already has this commit. Again, you might need to rebuild some stuff, because it is a "small" channel.

`jellyfin-ffmpeg` is cached in Hydra for the current master (2bd5a51a151e0eac8244b38a394c10aeb5c6f75d ), so we do know that it has been fixed and builds successfully (x86_64-linux).
