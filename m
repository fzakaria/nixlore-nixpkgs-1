From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.1.15 -> 1.3.0
Date: Sun, 05 Jan 2025 09:37:11 +0000
Message-ID: <353610.c2571563670@nixpkgs.nixlore.dev>
In-Reply-To: <353610@nixpkgs.nixlore.dev>
References: <353610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353610#issuecomment-2571563670
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the test VM the path `/nix/store` is mounted twice. It is a rw overlay in first place and afterwards a read-only re-mounted (see option `boot.readOnlyNixStore`).

Runc on the other hand tries to re-mount the "double" mounted `/nix/store`, which fails.

I do not see a issue on runc side, so I would pass ro to the volumes as shown in my last comment.
