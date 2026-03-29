From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Sun, 29 Mar 2026 22:48:43 +0000
Message-ID: <333546.rc3006884863@nixpkgs.nixlore.dev>
In-Reply-To: <333546.rc3006827290@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev> <333546.rc3006827290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#discussion_r3006884863
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -1,29 +1,372 @@
> [...]
> +      s/,(\s*\))/$1/g;
> +      s/\@retroactive //g;
> +    ' {} +
> +
> +    # CWPHYMode.mode11be (WiFi 7) requires macOS 15+ SDK; @unknown default covers it
> +    sed -i '/mode11be/d' Modules/Net/readers.swift
> +
> +    # Flatten nested xcassets groups (actool reimplementation doesn't handle subdirectories)

Implemented: https://github.com/NixOS/nixpkgs/pull/504838
