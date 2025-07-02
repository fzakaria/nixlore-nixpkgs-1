From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Wed, 02 Jul 2025 13:39:01 +0000
Message-ID: <409797.c3027927704@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3027927704
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @h0nlg Could you please provide a concrete example where a list would be necessary? As I said, for rsync and bash we only need one specific pattern that is actually used for CVEs, and all other patterns would be invalid, and there is no point in querying database with patterns that will never match anything.

1) there is a concrete requirement from @fricklerhandwerk to have a list "for dumb downstream tools"
2) `cpe:2.3:a:libarchive:libarchive:3.7.7:*:*:*:*:*:*:*` would [not get](https://nvd.nist.gov/products/cpe/detail/63B4A694-BE88-4102-945D-40AF80A1C8E5?namingFormat=2.3&orderBy=CPEURI&keyword=cpe%3A2.3%3Aa%3Alibarchive%3Alibarchive%3A3.7.7%3A*%3A*%3A*%3A*%3A*%3A*%3A*&status=FINAL%2CDEPRECATED) matched with your code. Please do not force every maintainer to research how the software vendor publishes CVE / CPE. 
3) https://github.com/NixOS/nixpkgs/issues/354012#issuecomment-2592617347
