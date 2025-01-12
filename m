From: "jjanzenn" <jjanzenn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: asymptote on Darwin
Date: Sun, 12 Jan 2025 17:55:50 +0000
Message-ID: <373106.c2585850541@nixpkgs.nixlore.dev>
In-Reply-To: <373106@nixpkgs.nixlore.dev>
References: <373106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373106#issuecomment-2585850541
X-GitHub-Login: jjanzenn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it is actually `texlive.asymptote.pkgs`?

Oh looks like you're probably right based on it failing underneath texlive. Looked into my flake.lock and found that it's failing on commit https://github.com/NixOS/nixpkgs/commit/2f9e2f85cb14a46410a1399aa9ea7ecf433e422e. I can't say I understand the nix texlive packages well enough to figure out how it works, but maybe `texliveFull` is still pulling in build 2.92?
