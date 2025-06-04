From: "idleberg" <idleberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nsis: 3.06.1 -> 3.11
Date: Wed, 04 Jun 2025 14:57:12 +0000
Message-ID: <413934.c2940367132@nixpkgs.nixlore.dev>
In-Reply-To: <413934@nixpkgs.nixlore.dev>
References: <413934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413934#issuecomment-2940367132
X-GitHub-Login: idleberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two more things I have noticed that are not directly related to the changes in this PR:

1. Running `makensis -VERSION` will print `v08-Mar-2025.cvs`, I'm not sure if this was intended. We could pass `VERSION=${version}` to the SCons flags so that it outputs the actual version.
2. Both [Homebrew](https://github.com/Homebrew/homebrew-core/blob/master/Formula/m/makensis.rb#L45) and [MacPorts](https://github.com/macports/macports-ports/blob/master/devel/nsis/Portfile#L65) pass `STRIP=0` as build arguments, the reason is described in this [issue](https://github.com/Homebrew/legacy-homebrew/issues/28718). Since the build succeeds, there's probably no need to follow their example, but still I wanted to bring it up. Any thoughts on this?
