From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Thu, 26 Jun 2025 08:37:10 +0000
Message-ID: <409797.rc2168520356@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2160061780@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2160061780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2168520356
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -252,3 +252,47 @@ Code to be executed on a peripheral device or embedded controller, built by a th
> [...]
> +### CPE {#sec-meta-identifiers-cpe}
> +
> +Common Platform Enumeration (CPE) is a specification maintained by NIST as part of the Security Content Automation Protocol (SCAP). It is used to identify software in National Vulnerabilities Database (NVD, https://nvd.nist.gov) and other vulnerability databases.
> +
> +Current version of CPE 2.3 consists of 13 parts:
> +
> +```
> +cpe:2.3:a:<vendor>:<product>:<version>:<update>:<edition>:<language>:<sw_edition>:<target_sw>:<target_hw>:<other>

Yeah we should probably clarify that this infrastructure provides partial support for now, on a best effort basis. And that leaving fields unspecified is okay-ish because at worst it may show up as false positive (and in a sense it's the CVE aggregators' job to report to or directly improve upstream) -- I think? Because right now providing any CPEs is better than nothing.
