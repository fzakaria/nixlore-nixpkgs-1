From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Thu, 02 Oct 2025 15:05:18 +0000
Message-ID: <421125.c3361634975@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3361634975
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An issue with the CPAN pURLs is the inclusion of the (required) author id. Since authors can vary across versions for authorized distributions, this could cause problems with version ranges and mapping to the single `affected.packageURL` field coming to CVE.

According to [cpan-definition.md](https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/cpan-definition.md), the implementation in this PR is correct however.

On CPAN multiple maintainers can have permissions to publish authorized releases for a distribution, for example:

- TIMB published [DBI 1.643](https://metacpan.org/release/TIMB/DBI-1.643)
- HMBRAND published [DBI 1.644](https://metacpan.org/release/HMBRAND/DBI-1.644)

Since the [pURL support](https://github.com/CVEProject/cve-schema/pull/407) in the new CVE format seems to only support a single `packageURL` in the `affected` section, a correct pURL like `pkg:cpan/HMBRAND/DBI` would give a false negative for a hypothetical vulnerability that effects versions 1.643 through 1.644.

I think we should wait adding pURLs to `perl-packages.nix` until this concern has been addressed or resolved in the pURL specification. @pombredanne @sjn
