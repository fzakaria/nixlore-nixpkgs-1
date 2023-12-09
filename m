From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibm-sw-tpm2: add Darwin support
Date: Sat, 09 Dec 2023 19:26:24 +0000
Message-ID: <273080.c1848640311@nixpkgs.nixlore.dev>
In-Reply-To: <273080@nixpkgs.nixlore.dev>
References: <273080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273080#issuecomment-1848640311
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change causes a large amount of rebuilds (I was suspecting this would be the case, see above), thus it needs to be rebased to staging: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging

This won't be necessary if `inherit makefile;` is made conditional on darwin, I think? Something like adding `// lib.optionalAttrs stdenv.isDarwin { inherit makefile; }` to the end of the file.
