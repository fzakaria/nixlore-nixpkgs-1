From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Mon, 27 Nov 2023 22:16:23 +0000
Message-ID: <270429.rc1406825788@nixpkgs.nixlore.dev>
In-Reply-To: <270429.rc1406812797@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev> <270429.rc1406812797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#discussion_r1406825788
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -1,21 +1,36 @@
> [...]
> +        src = fetchgit {
> +          url = "https://git.ffmpeg.org/ffmpeg.git";
> +          rev = "n6.0.1";
> +          hash = "sha256-CalWjjjJpXs0qGlF4zqJps1k8OhCFkwjq8pHnjt6k30=";
> +        };
> +      };
> +    };
> +  };

> And does that cause any issues?

I was able to build on x86_64-linux, and ofborg built on the other architectures. It failed on x86_64-linux saying that I hadn't specified the hash, but this is probably a bug as I built it and ofborg hasn't failed on the other targets.
