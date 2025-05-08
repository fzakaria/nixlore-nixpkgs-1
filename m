From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Thu, 08 May 2025 10:45:30 +0000
Message-ID: <405187.rc2079472586@nixpkgs.nixlore.dev>
In-Reply-To: <405187.patch.6cd1df5e5979@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev> <405187.patch.6cd1df5e5979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#discussion_r2079472586
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -30,12 +30,23 @@ Before adding a new package, please consider the following questions:
> [...]
>  
> +Special care has to be taken with security-critical software components.
> +* Any package that immediately would need to be tagged with `meta.knownVulnerabilities` is not fit for nixpkgs
> +* Any package depending on a known-vulnerable library should be considered carefully.
> +* Web engines like chromium and gecko receive frequent updates. Any package which does not keep up-to-date web engines should be considered vulnerable.
> +* (Web-)Services working on untrusted input should have a maintained and responsible upstream.
> +* Applications in the unix authentication stack such as PAM/DBUS-modules or SUID binaries should be considered carefully, and should have a maintained/responsible upstream.
> +* Encryption libraries should have a maintained and responsible upstream.

Any ideas how to word that most of the time we want some kind of known-competent upstream for such things?
