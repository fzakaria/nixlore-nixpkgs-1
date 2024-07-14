From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Sun, 14 Jul 2024 16:56:13 +0000
Message-ID: <327063.c2227412881@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2227412881
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is how Arch Linux handles golang, and it seems to be the same for rust. However, the problem is that people in the rust ecosystem are already familiar with the feeling of vendoring, which may undermine our assumptions about version compatibility.

I think you misunderstand.  Deleting the version information from Cargo.lock files in Nixpkgs would not change what versions of dependencies are used.  The real Cargo.lock file would still be used in the derivation — we just don't need that information at eval time, because the Cargo.lock file would still contain a list of all the packages required for the build, just not which ones depended on which other ones.
