From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-pkcs11: fix fapi configure option; init tpm2-pkcs11-{fapi,esapi}
Date: Tue, 08 Apr 2025 05:39:49 +0000
Message-ID: <396751.c2785280271@nixpkgs.nixlore.dev>
In-Reply-To: <396751@nixpkgs.nixlore.dev>
References: <396751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396751#issuecomment-2785280271
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One meet in the middle sort of change: we could have both an `esapi` and `fapi` passthru, and the package would default to `fapi` as it does now. (Then, we could expose a tpm2-pkcs11-esapi attribute that aliases to it).

https://github.com/tpm2-software/tpm2-pkcs11/blob/master/docs/FAPI.md is a good read. Basically, these are two fundamentally different packages depending on that config option.
