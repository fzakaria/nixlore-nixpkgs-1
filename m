From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wazuh-agent: init at 4.7.3
Date: Mon, 13 May 2024 13:39:34 +0000
Message-ID: <309573.rc1598496922@nixpkgs.nixlore.dev>
In-Reply-To: <309573.rc1597783865@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev> <309573.rc1597783865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573#discussion_r1598496922
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wazuh/package.nix b/pkgs/by-name/wa/wazuh/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +        sha256 = "sha256-Ct2yYX/g3PnnVvt9gOb1Uffqb/DCLIfcP8rTBva6yrA=";
> +      })
> +    (fetcher
> +      {
> +        name = "jemalloc";
> +        sha256 = "sha256-KyLoWzUsffVQukCKQiUeUejf+myRqi4ftIBKsxf/vKA=";
> +      })
> +  ];

This seems to be needed for per-Wazuh version dependency resolution https://github.com/wazuh/wazuh/blob/9709e57d92d611612c3f7eb178caf8638d73bf2e/src/Makefile#L673
https://github.com/wazuh/wazuh/blob/9709e57d92d611612c3f7eb178caf8638d73bf2e/src/Makefile#L1345-L1346
