From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ffmpeg` -> `frei0r` -> `opencv` -> `ffmpeg` circular dependency
Date: Sat, 27 Jul 2024 01:09:59 +0000
Message-ID: <330181.c2253689399@nixpkgs.nixlore.dev>
In-Reply-To: <330181@nixpkgs.nixlore.dev>
References: <330181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330181#issuecomment-2253689399
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Making `ffmpeg-bootstrap = ffmpeg-headless` would also prevent the +1 instance issue I mentioned.

It seems that we're in agreement then. One small thing though: I think, the alias should be the other way around (`ffmpeg-headless = ffmpeg-bootstrap`), so that overwriting/overriding `ffmpeg-headless` wouldn't accidentally break the bootstrapping. Or maybe even completely decoupled (`headless = mkFFmpeg "headless"; bootstrap = mkFFmpeg "headless"`) despite evaluating to the same derivation by default.
