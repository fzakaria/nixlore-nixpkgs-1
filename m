From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Thu, 02 Oct 2025 12:06:29 +0000
Message-ID: <421125.c3360876569@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3360876569
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My biggest problem here is `python313Packages.pandas` just doesn't equal `pkg:pypi/pandas`. The biggest strength of pURL is it more clearly defines what it's referring to than CPE and doesn't need centralized management. Just saying the pURL of our packages is a different package is a misuse of pURL.

I agree this is the case, but I do not think this is a problem here. I think of this similarly to the 'website' metadata URL: this has the website of the upstream software, not of the package 'in nixpkgs'.

Indeed there is value in being able to refer to 'the nix package' a la `pkg:nix`. Such identifiers should always be 'derived' and never 'specified' in nixpkgs. For that reason I think the current attribute names are kinda fine even if indeed they refer to the 'upstream' purl and not the purl of the package 'in nixpkgs'.

For SBOM generators, these would ideally grow to output _both_ the future accurate-but-typically-useless-without-further-metadata `pkg:nix` pURL _and_ the less-accurate-but-more-generically-useful  'upstream' pURL, along the lines of https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3302648016
