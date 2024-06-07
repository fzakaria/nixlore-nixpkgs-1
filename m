From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] challenger: init at 0.10.0
Date: Fri, 07 Jun 2024 09:47:10 +0000
Message-ID: <312528.rc1630956307@nixpkgs.nixlore.dev>
In-Reply-To: <312528.rc1630937701@nixpkgs.nixlore.dev>
References: <312528@nixpkgs.nixlore.dev> <312528.rc1630937701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312528#discussion_r1630956307
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/challenger/package.nix b/pkgs/by-name/ch/challenger/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    taler-exchange
> +    taler-merchant
> +  ];
> +
> +  preFixup = ''
> +    substituteInPlace $out/bin/challenger-{dbconfig,send-post.sh} \
> +      --replace-fail "/bin/bash" "${runtimeShell}"
> +  '';

`patchShebangs --host` will do nothing if there are no substitutes for free or in `buildInputs`.
