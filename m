From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 10:13:35 +0000
Message-ID: <296581.rc1527464442@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.0aaf0ebea125@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.0aaf0ebea125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527464442
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/update.py b/pkgs/os-specific/bsd/freebsd/update.py
> @@ -0,0 +1,178 @@
> [...]
> +        "ref": ref_name,
> +        "refType": ref_type,
> +        "supported": ref_name in supported_refs,
> +        "version": query_version(repo),
> +    }
> +
> +
> +# Normally uses /run/user/*, which is on a tmpfs and too small

I leave this up to you, but putting all code in a `main()` function helps to avoid accidentally introducing module-wide global variables.
