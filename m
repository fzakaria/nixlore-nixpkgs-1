From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Partially revert: "treewide: support NIX_SSL_CERT_FILE as an impureEnvVar"
Date: Sun, 27 Apr 2025 00:32:41 +0000
Message-ID: <401917.c2832822992@nixpkgs.nixlore.dev>
In-Reply-To: <401917@nixpkgs.nixlore.dev>
References: <401917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401917#issuecomment-2832822992
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're talking about darwin, the sandboxing there is completely different from the sandboxing of nix. AIUI it works using an allowlist instead of chroot.
(The current issue on darwin is: because the caFile is not added to the allowlist, systems with sandboxing enabled are not able to read it).

Let's say we remove `NIX_SSL_CERT_FILE` from `impureEnvVars` and make it a special case inside nix by changing the nix code so that it guarantees that `NIX_SSL_CERT_FILE` points at a cert file readable from inside the builder and that file's contents are the same as the `caFile`.
It wouldn't guarantee an exact location, just that if you read the file, it has what we need.
On linux, it may be hardcoded, like it already is (since we can make "symlinks").
On darwin it would be the same path as the configured `caFile` but the sandbox rules would make sure it is in the allowlist.

Not sure what should happen if the `caFile` value is misconfigured.
Should it leave the env var unset?
Should it set the env var to `/no-cert-file.crt`? (This is what the stdenv does if the env var is unset)
Should it just fail?

---

All this would make the `cacert` not required in cases where `NIX_SSL_CERT_FILE` support was patched into the app. In cases where only other names, like `SSL_CERT_FILE` are supported, we'd still need the hook.

---

I don't 100% understand what the comment is saying but I'll link it here:
https://github.com/NixOS/nixpkgs/blob/9b8ba51f55d6cb46357e8068128bbb2624eb620a/pkgs/stdenv/generic/setup.sh#L1007-L1015

I've been writing this message for too long, so I'll leave it at this for now.
