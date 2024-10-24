From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libamqpcpp: build with cmake support
Date: Thu, 24 Oct 2024 06:01:38 +0000
Message-ID: <349764.rc1814315064@nixpkgs.nixlore.dev>
In-Reply-To: <349764@nixpkgs.nixlore.dev>
References: <349764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349764#discussion_r1814315064
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libamqpcpp/default.nix b/pkgs/development/libraries/libamqpcpp/default.nix
> @@ -1,29 +1,35 @@
> [...]
>      owner = "CopernicaMarketingSoftware";
>      repo = "AMQP-CPP";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";
>      sha256 = "sha256-lHkYoppJ/wo6RRE6V4iN6JXz5OoErJUl4IyrwiCB9FM=";
>    };
>  
>    buildInputs = [ openssl ];

i think this should be a propagatedBuildInputs or what is the policy because i guess if you could also use amqp without ssl and then the downstream consumer of this package would need to decide
