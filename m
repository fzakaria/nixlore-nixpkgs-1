From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: switch to openexr_3
Date: Tue, 24 Dec 2024 08:42:17 +0000
Message-ID: <366939.c2560844963@nixpkgs.nixlore.dev>
In-Reply-To: <366939@nixpkgs.nixlore.dev>
References: <366939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366939#issuecomment-2560844963
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think, even more correct solution would be to update [default openexr version from 2 to 3](https://github.com/NixOS/nixpkgs/blob/296c5eb9769d5acf7eb18118365798b9c05b286c/pkgs/top-level/all-packages.nix#L10368) . But that's much bigger task.
> 
> Indeed. Should v2 be marked as insecure? (can we affort that?) It's a bit above my paygrade but [some of these CVEs](https://www.cvedetails.com/vulnerability-list/vendor_id-9960/product_id-17799/version_id-1763700/Openexr-Openexr-2.5.10.html) seems quite serious. Someone more knowledgeable in security should check though :-)

Before we can remove it, it would probably make sense to move all the packages currently using `openexr` 2 to `openexr_3`, then mark `openexr` 2 with `knownVulnerabilities`. This should allow us to backport the changes to stable without breakages (hopefully...). Then if we have no more dependents we can remove `openexr_2` completely.
Note that moving some of the packages to `openexr_3` will need to go through `staging` (e.g. `gst_all_1.gst-plugins-bad`)
