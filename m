From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Tue, 11 Aug 2026 12:50:39 +0000
Message-ID: <420575.c5253402524@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-5253402524
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, i believe that would work. And that approach would allow generating sbom stuff from "collective fetchers" such as cargo or npm, where one derivation needs to list multiple sources in its meta. In those fetchers, nix can't get the necessary info without IFD at all, and that'd be fixed by a meta output (or some entry in nix-support). The hard part is avoiding dependencies - just because some meta lists some other derivation doesn't mean we would want to add that dependency.
