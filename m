From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Tue, 13 May 2025 08:00:57 +0000
Message-ID: <405187.rc2086183141@nixpkgs.nixlore.dev>
In-Reply-To: <405187.rc2085783035@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev> <405187.rc2085783035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#discussion_r2086183141
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -30,12 +30,30 @@ Before adding a new package, please consider the following questions:
> [...]
> +Special care has to be taken with security-critical software components.
> +* Any package that immediately would need to be tagged with `meta.knownVulnerabilities` is unlikely to be fit for nixpkgs.
> +* Any package depending on a known-vulnerable library should be considered carefully.
> +* Packages typically used with untrusted data should have a maintained and responsible upstream. For example:
> +  * Web engines like Blink, Gecko or Webkit receive frequent updates. Any package which does not keep up-to-date web engines should be considered vulnerable.
> +  * Typically publicly exposed web-services working on untrusted input
> +  * Archives or rich documents commonly shared by email should be considered as potentially untrusted input, which should be considered for any package working with such files.
> +* Applications in the Unix authentication stack such as PAM/DBUS-modules or SUID binaries should be considered carefully, and should have a maintained and responsible upstream.

as that PR notes, there *should* never be a suid binary in the store:

> No suid binaries or devices should ever be in the nix store. If they are, something is seriously wrong.

but regardless of whether the binary itself is actually suid on-disk or if it's handled via `security.wrappers`, there is still an elevated risk of security vulnerabilities.
