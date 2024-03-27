From: "Assistant" <Assistant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flye: init at 2.9.3
Date: Wed, 27 Mar 2024 09:29:00 +0000
Message-ID: <299431.rc1540742616@nixpkgs.nixlore.dev>
In-Reply-To: <299431.rc1540694432@nixpkgs.nixlore.dev>
References: <299431@nixpkgs.nixlore.dev> <299431.rc1540694432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299431#discussion_r1540742616
X-GitHub-Login: Assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flye/package.nix b/pkgs/by-name/fl/flye/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    zlib
> +    curl
> +    libdeflate
> +  ];
> +
> +  preConfigure = ''
> +    substituteInPlace flye/polishing/alignment.py \
> +      --replace "/bin/bash" "${bash}/bin/bash"

I believe patchShebang wouldn't work in this situation, as it is a call to `/bin/bash` from `subprocess.check_call()` in python and not a shebang.
