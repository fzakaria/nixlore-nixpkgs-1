From: "tmssngr" <tmssngr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartsynchronize: init at 4.6.0
Date: Mon, 14 Apr 2025 12:48:54 +0000
Message-ID: <390039.rc2042071985@nixpkgs.nixlore.dev>
In-Reply-To: <390039.rc2041559914@nixpkgs.nixlore.dev>
References: <390039@nixpkgs.nixlore.dev> <390039.rc2041559914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390039#discussion_r2042071985
X-GitHub-Login: tmssngr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartsynchronize/package.nix b/pkgs/by-name/sm/smartsynchronize/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +          libXtst
> +        ]
> +      } \
> +      --prefix JAVA_HOME : ${jre} \
> +    )
> +    # add missing shebang for start script
> +    sed -i $out/bin/smartsynchronize \
> +      -e '1i#!/bin/bash'

I've removed the two `sed` invocations and now the launcher script still works.
