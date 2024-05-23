From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.3.3
Date: Thu, 23 May 2024 14:49:00 +0000
Message-ID: <309130.rc1611840023@nixpkgs.nixlore.dev>
In-Reply-To: <309130.rc1611691844@nixpkgs.nixlore.dev>
References: <309130@nixpkgs.nixlore.dev> <309130.rc1611691844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309130#discussion_r1611840023
X-GitHub-Login: cjshearer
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

Will do. Apparently [curl versions don't have an EoL](https://curl.se/mail/lib-2023-06/0034.html), but I'll include a list of known CVEs: 
`curl https://curl.se/docs/vuln-7.74.0.json | jq -r '.[].id' | sed 's/^/"/;s/$/"/'`
