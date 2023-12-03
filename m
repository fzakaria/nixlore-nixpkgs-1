From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkbootimage: init at 2.3-unstable-2022-05-26
Date: Sun, 03 Dec 2023 17:16:00 +0000
Message-ID: <270950.rc1413157512@nixpkgs.nixlore.dev>
In-Reply-To: <270950.patch.821a54b1fa93@nixpkgs.nixlore.dev>
References: <270950@nixpkgs.nixlore.dev> <270950.patch.821a54b1fa93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270950#discussion_r1413157512
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkbootimage/package.nix b/pkgs/by-name/mk/mkbootimage/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "antmicro";
> +    repo = "zynq-mkbootimage";
> +    rev = "872363ce32c249f8278cf107bc6d3bdeb38d849f";
> +    hash = "sha256-5FPyAhUWZDwHbqmp9J2ZXTmjaXPz+dzrJMolaNwADHs=";
> +  };
> +
> +  buildInputs = [ libelf pcre ];

I remembered this small detail: can you build this with elfutils instead of libelf?
Libelf is being discontinued:

https://github.com/NixOS/nixpkgs/pull/271568
