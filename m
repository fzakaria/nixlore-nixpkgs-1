From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Tue, 11 Aug 2026 13:23:11 +0000
Message-ID: <420575.c5253750116@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-5253750116
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  The hard part is avoiding dependencies - just because some meta lists some other derivation doesn't mean we would want to add that dependency.

IDK if that holds?  as long as the output isn't installed by default the other outputs still only pull in the ref-scanned dependencies (i.e. the runtime closure).  You'd only pull in the build time closure when looking at the meta; which is fair because SBOM *is* a description of the build time closure after all
