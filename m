From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.3.3
Date: Thu, 23 May 2024 13:22:17 +0000
Message-ID: <309130.rc1611691844@nixpkgs.nixlore.dev>
In-Reply-To: <309130@nixpkgs.nixlore.dev>
References: <309130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309130#discussion_r1611691844
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ideamaker/default.nix b/pkgs/applications/misc/ideamaker/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +      gssSupport = false;
> +      http2Support = false;
> +      opensslSupport = false; # suppresses flags unsupported by curl 7.47.0
> +      pslSupport = false;
> +      scpSupport = false;
> +    }).overrideAttrs
> +      (previous: {
> +        version = "7.47.0";

You need to check whether this version has any vulnerabilities and/or is EOL, and set `meta` appropriately.
