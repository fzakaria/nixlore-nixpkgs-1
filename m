From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: Create real docker socket instead of symlink
Date: Fri, 26 Apr 2024 15:50:05 +0000
Message-ID: <305803.c2079654851@nixpkgs.nixlore.dev>
In-Reply-To: <305803@nixpkgs.nixlore.dev>
References: <305803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305803#issuecomment-2079654851
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed the solution to use the socket `Symlinks` field instead of creating real extra sockets.
This is more similar to how the system behaved before, but creates the symlink as part of the sockets target.

@ofborg build nixosTests.podman
@ofborg build podman.tests
