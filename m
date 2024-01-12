From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Fri, 12 Jan 2024 21:01:00 +0000
Message-ID: <280279.c1889943571@nixpkgs.nixlore.dev>
In-Reply-To: <280279@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#issuecomment-1889943571
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should also consider building with java as optional feature using `withJava ? false` derivation parameter.

Alternatively, if it's possible to put the java bindings in a separate output, we could always build the java bindings and not worry about closure bloat in environments containing gdal with+without java support, as they'd both use the same underlying C++ library. But if it's difficult to split out a `-java` output then I think `withJava` is a good approach.
