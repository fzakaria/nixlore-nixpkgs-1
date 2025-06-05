From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: try using XDG_RUNTIME_DIR if available
Date: Thu, 05 Jun 2025 13:20:00 +0000
Message-ID: <414231.c2944291439@nixpkgs.nixlore.dev>
In-Reply-To: <414231@nixpkgs.nixlore.dev>
References: <414231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414231#issuecomment-2944291439
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a great idea.

However, it won't work in these scenarios:

- macOS doesn't seem to have this env var
- Even on Linux, running this with the same user but concurrently multiple times just breaks the same way as before

Does it make sense to check if we are in the sandbox, and if not, just create the stuff in the working dir?
