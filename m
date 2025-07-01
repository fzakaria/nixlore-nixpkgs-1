From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Tue, 01 Jul 2025 15:58:19 +0000
Message-ID: <409797.rc2177984441@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2157223441@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2157223441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2177984441
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -623,6 +628,50 @@ let
> [...]
> +            edition = "";
> +            sw_edition = "";
> +            target_sw = "";
> +            target_hw = "";
> +            language = "";
> +            other = "";
> +          } // attrs.meta.identifiers.cpeParts or { };
> +          cpe =

> I've added examples for rsync and bash. My assumption is that the semantic version splitting works for the majority of cases. If that's not correct, I'd prefer to remove this assumption instead of trying to accommodate all possible variations.

i have to admit, that my proposal to include the (\.|p) into the regex is too ambitious, given additional cases like this:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/su/sudo/package.nix#L20
i like pushing a **limited** amount of special cases to the maintainer, if they are not covered by the general approach. Pushing the majority of problems with semantic versioning including patch versions to the maintainer, is not a limited amount. Please use a list instead

> The goal here is to produce a mapping from the package to the identifier of this package
wrong assumption, there is no mapping from the package to the identifier. OR: there is no single mapping.
As said: the goal is to upload a list of CPE's and check for CVE. this list is to be understood as a query which needs to be wildcard as much as possible.

> The idea is that in the end there will be only one correct CPE for the specific version of the specific package, and we want to provide it and only it in Nixpkgs
CPE = query parameters

You can not make assumptions how people will request CVE, even under pressure, please use wildcard even for "hello":

so instead of
```
cpe:2.3:a:gnu:hello:2.12.2:-:*:*:*:*:*:*
```

you should create the search query with `*`:
```
cpe:2.3:a:gnu:hello:2.12.2:*:*:*:*:*:*:*
```

> Tools like Security Tracker can use data from cpeParts field to query vulnerabilities using different formats

@fricklerhandwerk can you please share some insights and/or requirements? Do you really want to parse cpeParts and postprocess or do you just want to upload the list of CPE for vulnerability pre-matching
