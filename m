From: "spacebanana420" <spacebanana420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scala-cli fails to build projects when using the --jvm argument
Date: Thu, 07 Mar 2024 15:06:30 +0000
Message-ID: <287268.c1983707758@nixpkgs.nixlore.dev>
In-Reply-To: <287268@nixpkgs.nixlore.dev>
References: <287268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287268#issuecomment-1983707758
X-GitHub-Login: spacebanana420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

java.package doesn't fix, but enabling nix-ld does. I added glibc to programs.nix-l.libraries. I also then added gcc and zlib so I can use native-image packaging with graalvm, but there are still missing libs it looks for it seems.

As an alternative to native-image, you can build an assembly jar with preeamble=false and then you can manually run graalvm (after installing it in the system) to build a native binary.
