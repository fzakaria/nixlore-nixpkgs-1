From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: build from source
Date: Sun, 14 Jul 2024 05:04:43 +0000
Message-ID: <319579.c2227197349@nixpkgs.nixlore.dev>
In-Reply-To: <319579@nixpkgs.nixlore.dev>
References: <319579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319579#issuecomment-2227197349
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several difficult parts of this.

There is some surgery required on the Javascript packages to remove binaries and their associated hash checks.

ringrtc and libsignal are rust libraries that have to be built and implanted back into the Javascript modules.

Signal's fork of webrtc has to be built, and that's a large build, with a similar level of difficulty as Electron.

Prior art:
https://software.opensuse.org/package/signal-desktop
https://github.com/alpinelinux/aports/tree/master/testing/signal-desktop
