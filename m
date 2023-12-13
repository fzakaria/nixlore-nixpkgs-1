From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwanted boilerplate: finalAttrs.finalPackage.doCheck
Date: Wed, 13 Dec 2023 08:52:46 +0000
Message-ID: <272978.c1853502273@nixpkgs.nixlore.dev>
In-Reply-To: <272978@nixpkgs.nixlore.dev>
References: <272978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272978#issuecomment-1853502273
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expressing it as a global `overrideAttrs (old: { doCheck = old.doCheck && stdenv.buildPlatform.canExecute stdenv.hostPlatform; })` may work, but the cross infra is to me too daunting to try to make major changes to.
