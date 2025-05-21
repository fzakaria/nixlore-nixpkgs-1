From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tpm2: default pkcs#11 module based on abrmd config
Date: Wed, 21 May 2025 08:12:06 +0000
Message-ID: <409326.rc2099654098@nixpkgs.nixlore.dev>
In-Reply-To: <409326.patch.f86ebd9ac575@nixpkgs.nixlore.dev>
References: <409326@nixpkgs.nixlore.dev> <409326.patch.f86ebd9ac575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409326#discussion_r2099654098
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -232,6 +232,8 @@
>  
>  - `dwarf-fortress-packages` now only contains one minor version for each major version since version 0.44. Saves should still be compatible, but you may have to change which minor version you were using if it was one other than the newest.
>  
> +- `tpm2-pkcs11` now is compiled without abrmd (Access Broker and Resource Manager Daemon) support by default, preferring the kernel resource manager. Use `tpm2-pkcs11.abrmd` if you would like a version with abrmd support. Note that the NixOS module picks the correct one automatically based on `security.tpm2.abrmd`.

Note that this isn't a _new_ breaking change (hence the backport label) - but we need to document it.
