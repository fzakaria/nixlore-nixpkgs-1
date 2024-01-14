From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: add systemd dependencies for depends
Date: Sun, 14 Jan 2024 22:24:50 +0000
Message-ID: <273642.c1891091687@nixpkgs.nixlore.dev>
In-Reply-To: <273642@nixpkgs.nixlore.dev>
References: <273642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273642#issuecomment-1891091687
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann The idea of putting things in `/run` is intriguing, but it's worth noting that it requires that any `depends` can only be on something in `/run`. There are certainly scenarios where that won't work, e.g. when you want an overylay's upper dir to be persistent.

This is an extremely frustrating problem, and honestly I think the answer is a systemd feature. I think we want "chroot mount units" or something. I've tried to hack this together manually with `RootDirectory=` on mount units, but I don't think it can be done currently.
