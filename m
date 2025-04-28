From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Partially revert: "treewide: support NIX_SSL_CERT_FILE as an impureEnvVar"
Date: Mon, 28 Apr 2025 11:45:42 +0000
Message-ID: <401917.c2834980355@nixpkgs.nixlore.dev>
In-Reply-To: <401917@nixpkgs.nixlore.dev>
References: <401917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401917#issuecomment-2834980355
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's say we remove NIX_SSL_CERT_FILE from impureEnvVars and make it a special case inside nix by changing the nix code so that it guarantees that NIX_SSL_CERT_FILE points at a cert file readable from inside the builder and that file's contents are the same as the caFile.
It wouldn't guarantee an exact location, just that if you read the file, it has what we need.

I do think this would be great, but I also don't think it's a viable short-term direction, since it requires a new nix release, and potentially there would be debate about whether a nixpkgs concept belongs in nix (I'm not sure if it is a nixpkgs or pure nix concept, but either way I'm not convinced it's a trivial change).

Short-term I am still convinced that https://github.com/NixOS/nixpkgs/pull/401942 (or https://github.com/NixOS/nixpkgs/pull/345322) is a straighforward fix, and I'd like to put our efforts into getting that merged rather than waiting on nix changes.
