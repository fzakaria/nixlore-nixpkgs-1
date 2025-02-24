From: "jimmidyson" <jimmidyson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govulncheck: Use latest go
Date: Mon, 24 Feb 2025 13:05:49 +0000
Message-ID: <384736.c2678364328@nixpkgs.nixlore.dev>
In-Reply-To: <384736@nixpkgs.nixlore.dev>
References: <384736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384736#issuecomment-2678364328
X-GitHub-Login: jimmidyson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jimmidyson is there a specific reason this is necessary? If I had to guess I'd say maybe it fails to analyze newer copies of go than the copy it's built with? If that's the case we might want to add a note to the main go packages to bump this to whatever latest buildGoModule when go itself is updated

Correct. It has to be built with a language version (minor version) of go equal to or later than the language version of the project it is analysing.
 
> Also @SuperSandro2000 do we still prefer changing go version in all-packages.nix?

I followed the approach https://github.com/NixOS/nixpkgs/pull/382567 which @SuperSandro2000 submitted for `golangci-lint`. Hope that's ok.
