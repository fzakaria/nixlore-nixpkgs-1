From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: remove /usr/lib and /usr/lib32 from LD_LIBRARY_PATH
Date: Wed, 25 Oct 2023 08:07:42 +0000
Message-ID: <263201.r1696640201@nixpkgs.nixlore.dev>
In-Reply-To: <263201@nixpkgs.nixlore.dev>
References: <263201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263201#pullrequestreview-1696640201
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We'll have to check whether this breaks the Steam runtime but otherwise, I don't see why we should have the lib dirs in LD_LIBRARY_PATH.

This was taken over from the old chroot made by @abbradar. Do you know why you added these in 3e395b71da1f99eb5ace8d99adb4b1f76424c3d6?

To get this merged quickly without testing steam, you could add these paths back in the Steam package (and verify `LD_LIBRARY_PATH` is still the same inside `steam-run`) and we can do that later.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
