From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.3.3
Date: Thu, 23 May 2024 13:21:37 +0000
Message-ID: <309130.rc1611690769@nixpkgs.nixlore.dev>
In-Reply-To: <309130@nixpkgs.nixlore.dev>
References: <309130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309130#discussion_r1611690769
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ideamaker/default.nix b/pkgs/applications/misc/ideamaker/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    meta.knownVulnerabilities = [
> +      "OpenSSL 1.0.1 is reaching its end of life on 2016/12/31 https://endoflife.software/applications/security-libraries/openssl"
> +    ];
> +  });
> +
> +  # we need curl 7.47.0, as the app segfaults on launch in 7.47.1 and beyond
> +  # (tested with 7.47.1, 7.50.3, 7.62, 7.79.1, and 8.7.1)
> +  curl_7_47 =

Should be called `curl_7_47_0`, given the comment
