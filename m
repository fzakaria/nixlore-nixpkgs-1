From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Tue, 13 May 2025 02:54:18 +0000
Message-ID: <405187.rc2085833878@nixpkgs.nixlore.dev>
In-Reply-To: <405187.rc2085793669@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev> <405187.rc2085793669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#discussion_r2085833878
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -30,12 +30,30 @@ Before adding a new package, please consider the following questions:
> [...]
> +* Encryption libraries should have a maintained and responsible upstream.
> +* Especially security-critical components that are part of larger packages should be unvendored (=use the nix package as dependency, instead of vendored and pinned sources).
> +* A "responsible upstream" includes various aspects, such as:
> +  * channels to disclose security concerns
> +  * being responsive to security concerns, providing fixes or workarounds
> +  * transparent public disclosure of security issues when they are found or fixed
> +  * These aspects are sometimes hard to verify, in which case an upstream that is not known to be irresponsible should be considered as responsible.
> +* Free software should be built from source where possible. Relying on vendored binary blobs can have devastating effects on security.

Practically speaking, for every supply chain attack attempt there are hordes of forgotten vulnerable old vendored versions of network-exposed libraries.
