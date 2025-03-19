From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Wed, 19 Mar 2025 22:31:44 +0000
Message-ID: <387173.c2738330109@nixpkgs.nixlore.dev>
In-Reply-To: <387173@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#issuecomment-2738330109
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can add myself. @jhol do you want to be added as a code owner as well?

---

The only remaining concern on my side is the home directory being `/build` by default instead of a non-existent directory like `/homeless-shelter`.

https://github.com/NixOS/nixpkgs/pull/387173#discussion_r1984212032

Not sure if some tools will just fail in CI if it doesn't exist, and I think one of the Docker tools tests expects it to be writable.

It seems like there might be some pollution though since `TMPDIR` is also set to `/build`.
