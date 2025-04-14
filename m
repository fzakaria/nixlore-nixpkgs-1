From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asitop -> macpm: fix python application build (Darwin-only) and migrate to maintained fork 'macpm'
Date: Mon, 14 Apr 2025 07:41:54 +0000
Message-ID: <397213.rc2041585867@nixpkgs.nixlore.dev>
In-Reply-To: <397213.rc2041114348@nixpkgs.nixlore.dev>
References: <397213@nixpkgs.nixlore.dev> <397213.rc2041114348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397213#discussion_r2041585867
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macpm/package.nix b/pkgs/by-name/ma/macpm/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "macpm";
> +  version = "2024-11-19";
> +  format = "setuptools";

This gives:

```
ERROR Backend 'setuptools.build_meta:__legacy__' is not available.
```

I'd rather keep this as-is unless you object strongly.
