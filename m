From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spider: init at 2.33.11
Date: Tue, 18 Mar 2025 15:48:17 +0000
Message-ID: <389848.rc2001372931@nixpkgs.nixlore.dev>
In-Reply-To: <389848.rc2001281189@nixpkgs.nixlore.dev>
References: <389848@nixpkgs.nixlore.dev> <389848.rc2001281189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389848#discussion_r2001372931
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spider/package.nix b/pkgs/by-name/sp/spider/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    "--skip=website::test_crawl_subdomains"
> +    "--skip=website::test_crawl_tld"
> +    "--skip=website::test_respect_robots_txt"
> +    "--skip=page::parse_links"
> +    "--skip=page::test_status_code"
> +    "--skip=pdl_is_fresh"
> +    "--skip=verify_revision_available"
> +  ];

Yes, they were failing. I added everything until the package built.
I thought it was obvious those were fails in the darwin sandbox because of the `++ lib.optionals stdenv.isDarwin`
Sandbox limitation: Attempted to create a NULL object
would probably be a better message, right? just like io_uring which is available outside the sandbox
