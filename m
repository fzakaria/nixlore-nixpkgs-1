From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add logging related options
Date: Wed, 31 Dec 2025 02:48:19 +0000
Message-ID: <332935.rc2654676565@nixpkgs.nixlore.dev>
In-Reply-To: <332935.patch.cbcc071f1c53@nixpkgs.nixlore.dev>
References: <332935@nixpkgs.nixlore.dev> <332935.patch.cbcc071f1c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332935#discussion_r2654676565
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -582,12 +575,67 @@ in
> [...]
> +          "referer"
> +          "agent"
> +          "custom"
> +          "none"
> +        ];
>          default = "common";
> -        example = "combined";
> +        example = "%{X-Forwarded-For}i %l %u %t \\\"%r\\\" %>s %b";

This example is no longer valid for this option
