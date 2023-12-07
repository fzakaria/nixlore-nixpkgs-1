From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/fetchpijul: Add cacert dependency, set impureEnvVars, and enable strictDeps
Date: Thu, 07 Dec 2023 10:16:01 +0000
Message-ID: <272520.c1845062485@nixpkgs.nixlore.dev>
In-Reply-To: <272520@nixpkgs.nixlore.dev>
References: <272520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272520#issuecomment-1845062485
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pijul is a build-time dependency and without `strictDeps` we don't differentiate between build- and run-time dependencies so anything that references a derivation produced with `fetchpijul` depends on `pijul` at "runtime". There's no runtime per se with sources, but you get what I mean, it could be that you already have the source fetched but nix will still fetch `pijul` when you try to use said source because it depends on it at runtime.

I can't really say for certain because the manual seems to support what you're saying but I also don't really understand that section, but I thought runtime dependencies were always strictly decided by references to which inputs are contained in the output paths of the derivation. It seems kinda weird for that not to be the case for the non-cross case (as per the manual).
