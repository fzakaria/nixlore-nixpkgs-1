From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Thu, 08 May 2025 10:50:23 +0000
Message-ID: <405187.rc2079479289@nixpkgs.nixlore.dev>
In-Reply-To: <405187.rc2079467565@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev> <405187.rc2079467565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#discussion_r2079479289
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -30,12 +30,23 @@ Before adding a new package, please consider the following questions:
> [...]
>  
>  If any of these questions' answer is no, then you should probably not add the package.
>  
> +Special care has to be taken with security-critical software components.
> +* Any package that immediately would need to be tagged with `meta.knownVulnerabilities` is not fit for nixpkgs
> +* Any package depending on a known-vulnerable library should be considered carefully.
> +* Web engines like chromium and gecko receive frequent updates. Any package which does not keep up-to-date web engines should be considered vulnerable.
> +* (Web-)Services working on untrusted input should have a maintained and responsible upstream.

Yeah, I switched to «e.g.» myself a minute later. I do think that any network data needs a justification of trustworthiness, so an «e.g.» is a good thing unless we have a wide-ish category which is just as bad. I mean, rich enough implementations PDF & DOC(X) & XLS(X) & video containers probably _are_ as bad, but there are few examples who even try.
