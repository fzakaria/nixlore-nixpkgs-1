From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Tue, 13 May 2025 20:40:36 +0000
Message-ID: <405187.rc2087597606@nixpkgs.nixlore.dev>
In-Reply-To: <405187.rc2085786736@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev> <405187.rc2085786736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#discussion_r2087597606
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -30,12 +30,30 @@ Before adding a new package, please consider the following questions:
> [...]
>  
>  If any of these questions' answer is no, then you should probably not add the package.
>  
> +Special care has to be taken with security-critical software components.
> +* Any package that immediately would need to be tagged with `meta.knownVulnerabilities` is unlikely to be fit for nixpkgs.
> +* Any package depending on a known-vulnerable library should be considered carefully.
> +* Packages typically used with untrusted data should have a maintained and responsible upstream. For example:
> +  * Web engines like Blink, Gecko or Webkit receive frequent updates. Any package which does not keep up-to-date web engines should be considered vulnerable.

I assume you're referring to Zen browser here. The thing is, to my knowledge, it _does_ keep up-to-date with Firefox in its development branch. The issue is that it doesn't make new releases quickly enough when Firefox announces a new version with fixed vulns. Additionally, it's not just the web engines: if you look through https://www.mozilla.org/en-US/security/known-vulnerabilities/firefox/, very few appear to be gecko bugs.
