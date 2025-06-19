From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Thu, 19 Jun 2025 14:54:50 +0000
Message-ID: <409797.rc2157223441@nixpkgs.nixlore.dev>
In-Reply-To: <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2157223441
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

i would make CPE a list.

reason: https://nvd.nist.gov/vuln/detail/cve-2024-12084

CPE: `cpe:2.3:a:samba:rsync:3.2.7:-:*:*:*:*:*:*`

the patch version is not contained in the cpeParts.update but in the cpeParts.version part. You should not make any assumption how vendors use the CPE, therefore match the 2 combinations by default
