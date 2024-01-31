From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update environment helpers in dockerTools docs, add fakeNss section
Date: Wed, 31 Jan 2024 09:52:09 +0000
Message-ID: <285223.rc1472570634@nixpkgs.nixlore.dev>
In-Reply-To: <285223.patch.0445c39047e7@nixpkgs.nixlore.dev>
References: <285223@nixpkgs.nixlore.dev> <285223.patch.0445c39047e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285223#discussion_r1472570634
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -902,102 +902,192 @@ The `name` argument is the name of the derivation output, which defaults to `fro
> [...]
>  
> -This provides the `env` utility at `/usr/bin/env`.
> +This provides the `env` utility at `/usr/bin/env` by linking to the `env` binary from the `coreutils` package.
>  
>  ### binSh {#sssec-pkgs-dockerTools-helpers-binSh}
>  
> -This provides `bashInteractive` at `/bin/sh`.
> +This provides a `/bin/sh` link to the `bash` binary from the `bashInteractive` package.

:+1: 
This I think we should commit to. It's the best UX for those who `exec -ti`, and changing it would frustrate a lot of users. We could provide an alternative for "minimal" images if desired. (Only for packages that actually "shell out" instead of `execv` and friends, so perhaps not _that_ minimal anyway.)
