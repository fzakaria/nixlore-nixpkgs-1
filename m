From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxmlxx3: 3.0.1 -> 3.2.5
Date: Sun, 05 Jan 2025 18:22:32 +0000
Message-ID: <354190.rc1903318133@nixpkgs.nixlore.dev>
In-Reply-To: <354190.rc1850821304@nixpkgs.nixlore.dev>
References: <354190@nixpkgs.nixlore.dev> <354190.rc1850821304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354190#discussion_r1903318133
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
> @@ -1,25 +1,79 @@
> [...]
> +    docbook5
> +    docbook-xsl-ns
> +    doxygen
> +    libxslt
> +    mm-common
> +    fop
> +    dblatex
> +  ];

Are they required even if `buildManual`, `buildPdf`, and `buildExamples` are off, as in the default?

If those don’t add extra dependencies then might as well just drop the feature flags and build them unconditionally. If they do, then the dependencies should probably be gated on them. (BTW, usually we’d call the flags `withManual` or `enableManual` rather than `buildManual`.)
