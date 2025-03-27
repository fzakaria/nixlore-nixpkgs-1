From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Thu, 27 Mar 2025 01:16:42 +0000
Message-ID: <360310.c2756170418@nixpkgs.nixlore.dev>
In-Reply-To: <360310@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#issuecomment-2756170418
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `angr-management` works till one tries to open a file (seg fault).

It doesn't seem to segfault when I open a binary using this current version of the PR.

This is how I am testing it:
https://github.com/pwncollege/dojo/blob/ed640ba6bb65eadee9439bceee4c5c7ef101f5a1/workspace/flake.nix#L32
https://github.com/pwncollege/dojo/blob/ed640ba6bb65eadee9439bceee4c5c7ef101f5a1/workspace/additional/additional.nix#L40

In other words, I'm using nixos-24.11, and overlaying the angr-management from this PR. I don't know nix nearly well enough to understand how this might complicate understanding the issue. Does this imply some dependencies for angr-management are now coming from nixos-24.11 instead of master; I assume not?

I'm using X (not sure if somehow Wayland could cause issues?).

---

I also asked the maintainers of the angr-management project what they think might lead to a segfault when opening a binary; they think a good place to start looking might be in qt (e.g. a version mismatch between qt and what is expected by https://github.com/mborgerson/pyside6_qtads for instance). They said the stack trace of the segfault would be very helpful.
