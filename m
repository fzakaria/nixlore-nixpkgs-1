From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flye: init at 2.9.3
Date: Wed, 27 Mar 2024 09:32:25 +0000
Message-ID: <299431.rc1540748207@nixpkgs.nixlore.dev>
In-Reply-To: <299431.rc1540694432@nixpkgs.nixlore.dev>
References: <299431@nixpkgs.nixlore.dev> <299431.rc1540694432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299431#discussion_r1540748207
X-GitHub-Login: kirillrdy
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

`patchShebang` does same thing as `substituteInPlace`, so I am not sure how its related to `subprocess.check_call()`
