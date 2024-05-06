From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-tss: 4.0.1 -> 4.1.0
Date: Mon, 06 May 2024 00:57:12 +0000
Message-ID: <307100.c2095032585@nixpkgs.nixlore.dev>
In-Reply-To: <307100@nixpkgs.nixlore.dev>
References: <307100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307100#issuecomment-2095032585
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tpm2-pytss` will run pycparser at build time to read headers from `tpm2-tss`.
Since I'm a maintainer of both packages, it would be a bit silly for me to introduce the breaking change in `tpm2-tss`.

This PR pulls a patch made by maintainers of `tpm2-pytss` that fixes the parsing of headers. This is not upstream yet.
see https://github.com/tpm2-software/tpm2-pytss/pull/571

I've run all the nixos-tests I could find and all dependencies (but I did that in a rebase on master because I did not have the CPU available to run those on staging).
