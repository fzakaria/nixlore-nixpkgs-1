From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Odin lang raylib is broken
Date: Mon, 06 Jan 2025 08:19:07 +0000
Message-ID: <348498.c2572534596@nixpkgs.nixlore.dev>
In-Reply-To: <348498@nixpkgs.nixlore.dev>
References: <348498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348498#issuecomment-2572534596
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's actually not needed. Using `mkShell` and `packages` works just fine. And LD_LIBRARY_PATH doesn't even do anything, since that's for dynamic libraries, and Odin links statically. This can also be confirmed by using `mkShellNoCC` instead, in which case that won't work.
