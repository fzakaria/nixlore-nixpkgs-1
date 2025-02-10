From: "luksquaresma" <luksquaresma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.duckduckgo-search
Date: Mon, 10 Feb 2025 23:25:21 +0000
Message-ID: <380636.c2649482021@nixpkgs.nixlore.dev>
In-Reply-To: <380636@nixpkgs.nixlore.dev>
References: <380636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380636#issuecomment-2649482021
X-GitHub-Login: luksquaresma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same exact issue when trying to make a rebuild and still couldn't figure out to that dependency it's related.

---

EDIT:

I've ran some tests with `--show-trace` on the nixos rebuild commands and was able to find the related dependency issue.

In my case it had to do with the package `open-webui` (commonly used with ollama). I was using it from the unstable branch and switching to stable (`24.11`) seem to have solved the issue for me (at least for the rebuild, still need to test the functionalities of this older package, `v.0.3.35`, and the newest one in `v.0.5.9`).
