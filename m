From: "theverygaming" <theverygaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Thu, 16 Jan 2025 07:44:05 +0000
Message-ID: <369540.rc1917891581@nixpkgs.nixlore.dev>
In-Reply-To: <369540.rc1917387021@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.rc1917387021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r1917891581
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

I have now fixed the build without the GUI, it's the one thing i seem to have forgotten to test.
For the other options, things automatically don't get built when the dependencies are missing - which doesn't seem to be the case for the GUI.

Also the whole thing with dependencies being 7.53 MiB surprises me, that's out of the question then.

I don't think the options are a large extra maintenance effort, and i can also see them being useful in other cases. For exmple if i remember correctly there once was a bug in libhackrf (or maybe it was another SDR library, this was some years ago) that caused connected hackRF devices to be opened (which means they are unusable by other programs) at library initialization. In such cases the option of disabling these sources may prove to be quite useful.

On top of that i do plan to add support for SatDump on darwin where some depdendencies may not be available, i can see the options being useful in that case too.

And a piece of software similar to this one, also with various sources for various SDR devices also has a bunch of options for each source, see https://github.com/NixOS/nixpkgs/blob/5bc9fbb71a82f00665b23bc128a83fea3e28bf44/pkgs/applications/radio/sdrpp/default.nix#L15-L64
