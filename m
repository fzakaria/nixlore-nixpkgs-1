From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlm: init at unstable
Date: Sat, 21 Dec 2024 20:27:26 +0000
Message-ID: <366952.rc1894683523@nixpkgs.nixlore.dev>
In-Reply-To: <366952.patch.67146764bb1d@nixpkgs.nixlore.dev>
References: <366952@nixpkgs.nixlore.dev> <366952.patch.67146764bb1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366952#discussion_r1894683523
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlm/package.nix b/pkgs/by-name/tl/tlm/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "yusufcanb";
> +    repo = "tlm";
> +    rev = "011058488d1b1763a28845c586bcf1140acd319d";
> +    hash = "sha256-UKvgwn8yvjcREWhmwLIN8Vpbn8Ud/7wu+IluAXTVZRY=";
> +  };
> +  buildInputs = [ ollamaVariant ];
> +  vendorHash = "sha256-hd/xj/PX0p7Ol0zan420QQzXbZLoDZRI1VQmcraeOTc=";
> +  doCheck = false;

Enable tests, find out why they are failing

The most common issue is networking, stuff wanting to access the Internet. For that we disable specific tests that has those issues. Maybe this is a dead end and you should disable tests because ollama when run download models from the internet but probably there is some unit tests that would help.
