From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sun, 21 Jan 2024 22:58:38 +0000
Message-ID: <270727.rc1461193827@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1460324547@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1460324547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1461193827
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/build-composefs-dump.py b/nixos/modules/system/etc/build-composefs-dump.py
> @@ -0,0 +1,207 @@
> [...]
> +
> +    paths: dict[str, ComposefsPath] = {}
> +    for attrs in config:
> +        target = attrs["target"]
> +        source = attrs["source"]
> +        mode = attrs["mode"]
> +
> +        if "*" in source:  # Path with globbing

I thought about this but ultimately wanted to stay aligned with the current implementation which you can see here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/etc/etc.nix#L24

Personally, I believe we ideally shouldn't allow globbing at all. But this is a separate problem.
