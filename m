From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii-draw: init at 0.3.0
Date: Fri, 29 Mar 2024 22:29:50 +0000
Message-ID: <300045.rc1544921630@nixpkgs.nixlore.dev>
In-Reply-To: <300045.patch.b56c11921422@nixpkgs.nixlore.dev>
References: <300045@nixpkgs.nixlore.dev> <300045.patch.b56c11921422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300045#discussion_r1544921630
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ascii-draw/package.nix b/pkgs/by-name/as/ascii-draw/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  };
> +
> +  # Silently fail autosaving to flatpak directory
> +  # Autosaving won't work, but program runs normally otherwise
> +  # https://github.com/Nokse22/ascii-draw/issues/31
> +  postPatch = ''
> +    substituteInPlace src/window.py \
> +      --replace-fail "/var/data" ""

Looks like this turned `/var/data/palettes` into `/palettes`?
