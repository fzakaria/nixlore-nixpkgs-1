From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage0-posix: move to top-level
Date: Fri, 28 Jun 2024 06:14:29 +0000
Message-ID: <322422.c2196215548@nixpkgs.nixlore.dev>
In-Reply-To: <322422@nixpkgs.nixlore.dev>
References: <322422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322422#issuecomment-2196215548
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The versions of these packages inside minimal-bootstrap are not designed to the standards of a regular nixpkgs package. Once such issue for example - is that binaries are unable to be placed in `$out/bin` as expected. The derivations for these tools are not considered discrete and independent packages themselves, and only work within the context minimal-bootstrap. In addition minimal-bootstrap is intended to provide no API surface or stability guarantees beyond a final "tarball" of tools. This hard separation is intended to allow minimal-bootstrap to evolve freely and independently.

End users who wish to play around with stage0 or mes may be better served with a dedicated package built on top of the regular stdenv that can enable more features, better platform support, and timely updates.
