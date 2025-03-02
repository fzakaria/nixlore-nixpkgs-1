From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvrescue: init at 24.07
Date: Sun, 02 Mar 2025 18:08:01 +0000
Message-ID: <386357.c2692841686@nixpkgs.nixlore.dev>
In-Reply-To: <386357@nixpkgs.nixlore.dev>
References: <386357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386357#issuecomment-2692841686
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to use `wrapProgram` to set `PATH` to include ffmpeg and mediainfo.

The cleanest solution for the font I know of is `substituteInPlace`.
Since Liberation is the last fallback font it checks, Darwin should still find an Apple font first as intended, but will also fallback to Liberation if that fails.

Interpolating the font package directly is the best way I know how to do this – I imagine it’s possible to have a NixOS system without Liberation installed – so that dependency relationship should be tracked.
I don't know of any simple way to let this choose an arbitrary font without fontconfig.

I don’t know how stable the `{pkgs.liberation_ttf}/share/fonts/truetype/LiberationSans-Regular.ttf` path is expected to be. I threw in an assertion for now just in case.
