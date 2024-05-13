From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: "winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?" Seeing this error with Bottles when running a game
Date: Mon, 13 May 2024 22:11:10 +0000
Message-ID: <311004.c2108889811@nixpkgs.nixlore.dev>
In-Reply-To: <311004@nixpkgs.nixlore.dev>
References: <311004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311004#issuecomment-2108889811
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a boring bisect, I finally found the faulty commit: https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/bd97973ce0f2c5495bcda5cccd4f7ef7dcb7febc.

[Reverting it](https://github.com/NixOS/nixpkgs/files/15300328/gst.patch.txt) fixes the issue, even on the current version.
EDIT: Do note that this commit was created to fix https://gitlab.freedesktop.org/gstreamer/gstreamer/-/issues/2877 upstream

I'll leave the choice of what to do to someone with more authority with me.
