From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add "/run/opengl-driver" to jellyfin runtimeDeps
Date: Tue, 28 May 2024 22:06:03 +0000
Message-ID: <315415.c2136182212@nixpkgs.nixlore.dev>
In-Reply-To: <315415@nixpkgs.nixlore.dev>
References: <315415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315415#issuecomment-2136182212
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm annoyed that this override was necessary.
Overriding ffmpeg shouldn't be needed to get Jellyfin with QSV running.

Intel Media SDK can act as a proxy that dispatches to onevpl-intel-gpu. This allows the ffmpeg package compiled without `--enable-libvpl` (but with `--enable-libmfx`) to dispatch to onevpl-intel-gpu and thus use QSV on platforms like alder lake and newer.
