From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: fix warning
Date: Tue, 30 Jul 2024 03:12:37 +0000
Message-ID: <330931.c2257374995@nixpkgs.nixlore.dev>
In-Reply-To: <330931@nixpkgs.nixlore.dev>
References: <330931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330931#issuecomment-2257374995
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that makes sense.

Ever since #318872 I've been thinking about a way to detect "useless use of pkgs.writeText" and how it could be converted to `builtins.toFile`, but the more I think about it the less achievable it seems. Never mind static analysis; even eval time checking of the content doesn't tell you much in cases like these where something in the input _could_ contain a store path, depending on user input.

I think I just gotta let it go...
