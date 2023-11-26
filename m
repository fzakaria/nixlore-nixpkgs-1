From: "pongo1231" <pongo1231@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] distrobox: 1.5.0.2 -> 1.6.0.1
Date: Sun, 26 Nov 2023 02:58:28 +0000
Message-ID: <268800.c1826474458@nixpkgs.nixlore.dev>
In-Reply-To: <268800@nixpkgs.nixlore.dev>
References: <268800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268800#issuecomment-1826474458
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been able to pinpoint the regression to https://github.com/89luca89/distrobox/commit/5dd7b00e3f095e1976c0e2aa4f972efdcd6f4f3a. Not sure why that is though as I don't think those mounts should matter?

> I don't get the rationale behind that comment, i believe resolving the symlink is what we actually want here.

So it always mounts `/run/current-system/sw/bin/distrobox-init` as `/usr/bin/entrypoint` in the container rather than a specific store path which might eventually get garbage collected, no?
