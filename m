From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: unbundle vendored libraries
Date: Fri, 03 Jan 2025 16:09:08 +0000
Message-ID: <370353.c2569474321@nixpkgs.nixlore.dev>
In-Reply-To: <370353@nixpkgs.nixlore.dev>
References: <370353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370353#issuecomment-2569474321
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are not going to set knownVulnerabilities as long as hydra is not building the package!

This is not how it works. I understand your strong feelings on the matter but the consensus was pretty clearly against Hydra building insecure packages in https://github.com/NixOS/nixpkgs/pull/351429 and `knownVulnerabilities` is there for a reason. Packages with known vulnerabilities must be marked or we are doing a disservice to our users and individual package maintainers cannot override our project‐wide security practices.

If we can demonstrate that the vulnerabilities are not exploitable then that’s another thing, but that is a high bar to clear and many vulnerabilities have been incorrectly claimed to have no practical impact in the past.

I agree that source‐based unbundling is not a good solution when there is checked‐in pregenerated binding code that may not be compatible with newer versions. Using `src` also means that we don’t apply any patches from our derivations, even though those may include critical security fixes. I think the best approach here is to stick with the vendored libraries for now but

1. ask upstream to update them (they have already done that for some libraries, but e.g. FreeType is still behind); and
2. ask them to come up with a way for distros to use system‐provided libraries.
