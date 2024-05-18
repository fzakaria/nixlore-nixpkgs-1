From: "javaes" <javaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.walrus: fix python 3.12 build
Date: Sat, 18 May 2024 10:41:51 +0000
Message-ID: <312546.c2118771451@nixpkgs.nixlore.dev>
In-Reply-To: <312546@nixpkgs.nixlore.dev>
References: <312546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312546#issuecomment-2118771451
X-GitHub-Login: javaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @RaghavSood , could it be possible that the Redis which is being used in the `aarch64-darwin` build is not properly sandboxed?

The tests cases should spawn their own Redis instance, but there seems to be one running already:
```
39751:M 18 May 2024 01:27:51.972 # Warning: Could not create server TCP listening socket *:6379: bind: Address already in use
```
