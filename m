From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape: 1.3.2 -> 1.4
Date: Mon, 14 Oct 2024 21:06:20 +0000
Message-ID: <348253.c2412344684@nixpkgs.nixlore.dev>
In-Reply-To: <348253@nixpkgs.nixlore.dev>
References: <348253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253#issuecomment-2412344684
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the build on macOS is broken just because clang there is ancient:
> The CXX compiler identification is Clang 13.0.1

Maybe you can fix this by pulling new Clang stdenv explicitly, with `clang18Stdenv`.
Why the hell it is so old there I don't know, it should be Clang 16 by default.

Does it happen on real hardware also, it isn't broken only in CI right? Because for me it shows Clang 16 during eval at least (with `system = "x86_64-darwin"` set).
