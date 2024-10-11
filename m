From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Fri, 11 Oct 2024 07:43:05 +0000
Message-ID: <327063.c2406743600@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2406743600
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not the problem.

The problem is that cargo vendor does not promise a stable output format _at all_, for git dependencies or crate tarballs.  The reason it is not allowed for Git dependencies specifically in Nixpkgs is that, since we became aware of this problem, only the representation of Git dependencies has changed in practice.  When that happened, we decided to disallow fetching git dependencies with fetchCargoTarball, as a compromise solution that solved the immediate problem, but at any time a new version of cargo vendor could also change the representation for tarball crates, and then we'd have a big problem.
