From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Thu, 28 Mar 2024 21:51:00 +0000
Message-ID: <293107.r1967428354@nixpkgs.nixlore.dev>
In-Reply-To: <293107@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#pullrequestreview-1967428354
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary for new reviewers: 

Scalene is a high-performance profiler for python that includes cpu, memory, and gpu. 

This builds from PyPi-downloaded package. 

## Addressing the open requests

1. The build is entirely from source , not incorporating the binary blobs from the wheel.   `meta.sourceProvenance` does not need to be set.
2.  Building from the github source is infeasible due to the structure of setup.py -- it combines C header/source downloads and platform-specific compiles.
3. The C headers and sources are included in the installable package so we are able to build from scratch. Only the unit tests are missing.
