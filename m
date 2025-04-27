From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: documentation on aapt via `GRADLE_OPTS` is wrong/does not work
Date: Sun, 27 Apr 2025 16:33:45 +0000
Message-ID: <402297.c2833538225@nixpkgs.nixlore.dev>
In-Reply-To: <402297@nixpkgs.nixlore.dev>
References: <402297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402297#issuecomment-2833538225
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way to do it is by putting the following in local.properties (yes... a file...) in the root of the project:

`android.aapt2FromMavenOverride=/nix/store/k8spr2mqms0xdbk1gc9ychx2avh66c7g-androidsdk/libexec/android-sdk/build-tools/35.0.0/aapt2`

This may be slightly more reliable. But, yes, GRADLE_OPTS is awful. I believe you have to restart the daemon for those options to take effect, which makes it work better in things like CI pipelines.
