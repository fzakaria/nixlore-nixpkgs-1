From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Tue, 01 Jul 2025 14:54:07 +0000
Message-ID: <409797.rc2177829362@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2157223441@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2157223441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2177829362
X-GitHub-Login: YorikSar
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

I've added examples for rsync and bash. My assumption is that the semantic version splitting works for the majority of cases. If that's not correct, I'd prefer to remove this assumption instead of trying to accommodate all possible variations.

The goal here is to produce a mapping from the package to the identifier of this package. So far you provided an example of rsync that just uses different values in the CPE fields, so we should specify this just for the rsync package. CPE `cpe:2.3:a:samba:rsync:3.2:7:*:*:*:*:*:*` is not valid for rsync, just as CPE `cpe:2.3:a:gnu:hello:2.12.2:-:*:*:*:*:*:*` is not valid for hello, so we shouldn't have these guesses attached to these versions of these packages. Tools like Security Tracker can use data from `cpeParts` field to query vulnerabilities using different formats. The idea is that in the end there will be only one correct CPE for the specific version of the specific package, and we want to provide it and only it in Nixpkgs. In case Security Tracker finds that this identifier is wrong, we should fix the identifier.
