From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] net-tools: adjust homepage to have index-able URL
Date: Tue, 03 Jun 2025 11:51:57 +0000
Message-ID: <396587.c2934880231@nixpkgs.nixlore.dev>
In-Reply-To: <396587@nixpkgs.nixlore.dev>
References: <396587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396587#issuecomment-2934880231
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst 

> If your SBOM tool only considers meta.homepage of Nix packages it is fundamentally broken and needs to be fixed.

the meta.homepage is the most practical way to go because commercial SBOM tools like blackduck say: we dont care about custom package manager (which are even not finalized):

https://github.com/package-url/purl-spec/pull/314
https://community.blackduck.com/s/article/Purl-types-supported-by-Black-Duck

big surprise: no other tool noticed CVE-2024-53427 & CVE-2025-48060 (which affects the bootstrapping of darwin): https://github.com/NixOS/nixpkgs/issues/411881

the "fundamentally broken" tool blackduck did notice it.
