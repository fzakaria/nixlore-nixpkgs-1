From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: init at 0.9.0, add module
Date: Mon, 16 Dec 2024 10:37:50 +0000
Message-ID: <350730.rc1886577819@nixpkgs.nixlore.dev>
In-Reply-To: <350730.rc1886199890@nixpkgs.nixlore.dev>
References: <350730@nixpkgs.nixlore.dev> <350730.rc1886199890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350730#discussion_r1886577819
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/whoogle-search.nix b/nixos/modules/services/networking/whoogle-search.nix
> @@ -0,0 +1,77 @@
> [...]
> +        description = "Address to listen on for the web interface.";
> +      };
> +
> +      httpsOnly = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = "Enforce HTTPS redirects for all requests.";
> +      };

yeah, I think it's for reverse proxy usage: https://github.com/benbusby/whoogle-search#https-enforcement
Since there is no real use for it in NixOS, I think we should remove this option to avoid confusion.
