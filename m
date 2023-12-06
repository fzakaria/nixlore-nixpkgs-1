From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Wed, 06 Dec 2023 19:37:48 +0000
Message-ID: <267311.c1843570714@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-1843570714
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A compromise approach with less patches would be to build mixed-arch packages but still teach `qtbase` to use `qmake` from the `buildHost` version of itself, i.e. the `XQMAKESPEC` stuff in `qtbase-setup-hook.sh`. But I don't think that it's good packaging.

UPD: nope, that won't be less patches, I somehow completely ignored that those boilerplate cmake changes are needed exactly for the purpose of finding binaries in separate `buildHost` packages.
