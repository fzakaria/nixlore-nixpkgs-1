From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgis
Date: Thu, 23 Nov 2023 16:32:15 +0000
Message-ID: <268936.c1824699787@nixpkgs.nixlore.dev>
In-Reply-To: <268936@nixpkgs.nixlore.dev>
References: <268936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268936#issuecomment-1824699787
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was already based on master at the time, so that shouldn’t be the issue.

The failure was due to some PostgreSQL packages using llvmPackages.stdenv on Linux, which doesn’t use libc++ (resulting in `stdenv.cc.libcxx` being null). I pushed an updated PR taking that into account.
