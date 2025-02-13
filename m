From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor tries to change into non-existent directory
Date: Thu, 13 Feb 2025 05:25:39 +0000
Message-ID: <377986.c2655515122@nixpkgs.nixlore.dev>
In-Reply-To: <377986@nixpkgs.nixlore.dev>
References: <377986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377986#issuecomment-2655515122
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is different from the others in the sense that this uses depsExtraArgs.postBuild instead of using $cargoDepsCopy in the postPatch phase of the main drv (since it wanted to fix the hash mismatch in the FOD)

fetchCargoVendor is a bit weird in the sense that it passes the extra args to the -vendor-staging FOD, instead of the -vendor drv.
IMO this is more useful, but there should probably be some way to pass extra stuff to the -vendor drv itself.
