From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Wed, 15 Jan 2025 21:56:53 +0000
Message-ID: <369540.rc1917387021@nixpkgs.nixlore.dev>
In-Reply-To: <369540.patch.c1baf807e81d@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.patch.c1baf807e81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r1917387021
X-GitHub-Login: Pandapip1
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

Two things:

- I can't imagine that too many people will be using these option flags. They are typically used when a non-free dependency has to be used to enable the feature, or if the option significantly changes how the program works (e.g. monado's tracing support). This is a lot to maintain, and disk space is relatively cheap nowadays.
- If you decide to keep the flags, can I recommend you put them at the bottom of the parameter list so they can be differentiated from dependencies at a glance?
