From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-builder: optimize - reduce execve calls when sourcing
Date: Mon, 16 Jun 2025 15:22:29 +0000
Message-ID: <417132.c2977074366@nixpkgs.nixlore.dev>
In-Reply-To: <417132@nixpkgs.nixlore.dev>
References: <417132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417132#issuecomment-2977074366
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe having the benchmark in tree is a bit too noisy anyways. What's important is the test that counts the execve calls. I factored it out and put it in `tests.stdenv`.

It can now be built via `tests.stdenv.ensure-no-execve-in-setup-sh`
