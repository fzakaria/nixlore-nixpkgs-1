From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Tue, 13 May 2025 06:41:02 +0000
Message-ID: <405187.rc2086034574@nixpkgs.nixlore.dev>
In-Reply-To: <405187.rc2085782052@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev> <405187.rc2085782052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#discussion_r2086034574
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -30,12 +30,30 @@ Before adding a new package, please consider the following questions:
> [...]
> +* Any package depending on a known-vulnerable library should be considered carefully.
> +* Packages typically used with untrusted data should have a maintained and responsible upstream. For example:
> +  * Web engines like Blink, Gecko or Webkit receive frequent updates. Any package which does not keep up-to-date web engines should be considered vulnerable.
> +  * Typically publicly exposed web-services working on untrusted input
> +  * Archives or rich documents commonly shared by email should be considered as potentially untrusted input, which should be considered for any package working with such files.
> +* Applications in the Unix authentication stack such as PAM/DBUS-modules or SUID binaries should be considered carefully, and should have a maintained and responsible upstream.
> +* Encryption libraries should have a maintained and responsible upstream.
> +* Especially security-critical components that are part of larger packages should be unvendored (=use the nix package as dependency, instead of vendored and pinned sources).

> I don't think packages need to be "especially" security-critical for this to be a requirement.

True! What i wanted to communicate was: We might want to unvendor things that are not directly security-critical, but security-critical components in particular should be unvendored. Will have a think about better wording.
