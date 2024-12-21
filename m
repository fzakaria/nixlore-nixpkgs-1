From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlm: init at unstable
Date: Sat, 21 Dec 2024 22:39:19 +0000
Message-ID: <366952.rc1894697737@nixpkgs.nixlore.dev>
In-Reply-To: <366952.patch.67146764bb1d@nixpkgs.nixlore.dev>
References: <366952@nixpkgs.nixlore.dev> <366952.patch.67146764bb1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366952#discussion_r1894697737
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlm/package.nix b/pkgs/by-name/tl/tlm/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-UKvgwn8yvjcREWhmwLIN8Vpbn8Ud/7wu+IluAXTVZRY=";
> +  };
> +  buildInputs = [ ollama ];
> +  vendorHash = "sha256-hd/xj/PX0p7Ol0zan420QQzXbZLoDZRI1VQmcraeOTc=";
> +
> +  # Test expects a config file, so we create an empty one
> +  checkPhase = ''
> +    touch .tlm

You are overriding the default test code, that would skip the test. Add it in `preCheck` instead.
