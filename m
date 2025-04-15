From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] net-tools: adjust homepage to have index-able URL
Date: Tue, 15 Apr 2025 10:49:33 +0000
Message-ID: <396587.c2804640698@nixpkgs.nixlore.dev>
In-Reply-To: <396587@nixpkgs.nixlore.dev>
References: <396587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396587#issuecomment-2804640698
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

src URLs are the *only* way to go with nixpkgs. (Or, to be more precise, you must consider all fixed-output derivations.)

Take this override, for example:
https://github.com/NixOS/nixpkgs/blob/02f17eb63e47e2a2cbdf463d74e532228752e888/pkgs/applications/misc/prusa-slicer/default.nix#L46-L69

To get a proper SBOM for prusa-slicer, you need to include both of these ad-hoc defined/overriden libraries.
No amount of `meta.homepage` gathering will save you there.
If your SBOM tool only considers `meta.homepage` of Nix packages it is fundamentally broken and needs to be fixed.
