From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: fix build failing due to pyside2 requiring python <3.11
Date: Fri, 03 Nov 2023 06:19:38 +0000
Message-ID: <263547.c1791939173@nixpkgs.nixlore.dev>
In-Reply-To: <263547@nixpkgs.nixlore.dev>
References: <263547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263547#issuecomment-1791939173
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 263547` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- renderdoc

I tested the binary with a few traces and it seems to work.

Not sure whether pinning an older python version for application packages is a standard thing to do, but I don't see any other options here. Upstream doesn't intend to add python 3.11 support to pyside2. In order to get renderdoc working with 3.11 it would need to be using pyside6, which would require porting renderdoc to qt6. Unlikely to happen any time soon.
