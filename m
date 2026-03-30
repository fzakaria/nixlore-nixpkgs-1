From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Mon, 30 Mar 2026 05:20:50 +0000
Message-ID: <333546.rc3007597364@nixpkgs.nixlore.dev>
In-Reply-To: <333546.rc3006827290@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev> <333546.rc3006827290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#discussion_r3007597364
X-GitHub-Login: 4evy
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

Thanks a lot!
