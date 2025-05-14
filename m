From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Wed, 14 May 2025 08:43:13 +0000
Message-ID: <405187.rc2088406643@nixpkgs.nixlore.dev>
In-Reply-To: <405187.rc2087586305@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev> <405187.rc2087586305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#discussion_r2088406643
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -30,12 +30,31 @@ Before adding a new package, please consider the following questions:
> [...]
> +
> +* Any package that immediately would need to be tagged with `meta.knownVulnerabilities` is unlikely to be fit for nixpkgs.
> +* Any package depending on a known-vulnerable library should be considered carefully.
> +* Packages typically used with untrusted data should have a maintained and responsible upstream. For example:
> +  * Any package which does not follow upstream security policies should be considered vulnerable. In particular, packages that vendor or fork web engines like Blink, Gecko or Webkit need to keep up with the frequent updates of those projects.
> +  * Services which typically work on web traffic are working on untrusted input.
> +  * Data (such as archives or rich documents) commonly shared over untrusted channels (e.g. email) is untrusted.
> +* Applications in the Unix authentication stack such as PAM/D-Bus-modules or SUID binaries should be considered carefully, and should have a maintained and responsible upstream.

No? PAM-modules and D-Bus-modules are not compound words, and therefore, there should not be a hyphen. While hyphens are typically used for compound adjectives (e.g. well-maintained), here PAM and D-Bus are being used as noun adjuncts and therefore should NOT be hyphenated.
