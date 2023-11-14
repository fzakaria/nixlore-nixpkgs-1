From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Added games/gnoll dice roller
Date: Tue, 14 Nov 2023 10:48:36 +0000
Message-ID: <266976.rc1392389958@nixpkgs.nixlore.dev>
In-Reply-To: <266976.r1729423992@nixpkgs.nixlore.dev>
References: <266976@nixpkgs.nixlore.dev> <266976.r1729423992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266976#discussion_r1392389958
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnoll/default.nix b/pkgs/games/gnoll/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ianfhunter";
> +    repo = "GNOLL";
> +    rev = "v${version}";
> +    sha256 = "1s495qmakw2n50x11klf6wb2869b5v94wsihq4r19mqdbg1pxm1y";
> +  };
> +
> +  buildInputs = [ python39 flex bison ];

I think that it's slightly more appropriate to have these as `nativeBuildInputs`, as they are required for compilation and not at runtime (right? I tested it and gnoll seems to work, but I'm not familiar with it).
