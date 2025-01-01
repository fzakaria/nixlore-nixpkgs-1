From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pigg
Date: Wed, 01 Jan 2025 14:48:41 +0000
Message-ID: <332740.c2567037211@nixpkgs.nixlore.dev>
In-Reply-To: <332740@nixpkgs.nixlore.dev>
References: <332740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332740#issuecomment-2567037211
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now whenever it tries to create the info file mode 666, the umask is clipping it to 644, so it fails to delete the file as a different (non-root) user.
I am becoming less confident that this works as intended on *any* OS.

It could set the permissions as a second step, but then that would need to be patched in multiple files and this begins to feel super hacky.

I believe this is partially an upstream bug.
