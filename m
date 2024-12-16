From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: init at 0.9.0, add module
Date: Mon, 16 Dec 2024 05:37:12 +0000
Message-ID: <350730.rc1886199890@nixpkgs.nixlore.dev>
In-Reply-To: <350730.patch.1cf796812aaa@nixpkgs.nixlore.dev>
References: <350730@nixpkgs.nixlore.dev> <350730.patch.1cf796812aaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350730#discussion_r1886199890
X-GitHub-Login: FliegendeWurst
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

This option is a bit mysterious to me. I assume it is for reverse-proxy usage, right? Because I don't think Whoogle will serve both HTTP and HTTPS on the same port. But if it is for reverse-proxy usage, you can just configure a HTTPS redirect there...

I suppose we can keep it anyway.
