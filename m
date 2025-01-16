From: "theverygaming" <theverygaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Thu, 16 Jan 2025 03:59:51 +0000
Message-ID: <369540.rc1917630831@nixpkgs.nixlore.dev>
In-Reply-To: <369540.rc1917387021@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.rc1917387021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r1917630831
X-GitHub-Login: theverygaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satdump/package.nix b/pkgs/by-name/sa/satdump/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  jemalloc,
> +  volk,
> +  nng,
> +  curl,
> +  # Optional dependencies
> +  withZIQRecordingCompression ? true,
> +  zstd,
> +  withGUI ? true,

- I chose to add these options because most of them are SDR sources, realistically people may only own a small subset of the receivers the software supports, so they may prefer to keep some of them disabled to save disk space. I can see SatDump being used in more embedded-ish applications where disk space may actually matter
- Each of the flags is above the dependencies it enables, which i think is more readable than having the dependencies alltogether above the flags
