From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pypdfium2: pin to git revision
Date: Fri, 31 Jan 2025 18:07:48 +0000
Message-ID: <378177.rc1937729432@nixpkgs.nixlore.dev>
In-Reply-To: <378177.rc1936655090@nixpkgs.nixlore.dev>
References: <378177@nixpkgs.nixlore.dev> <378177.rc1936655090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378177#discussion_r1937729432
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -3,21 +3,22 @@
> [...]
>  
> -  headers = fetchurl {
> -    url = "https://pdfium.googlesource.com/pdfium/+archive/refs/heads/chromium/${pdfiumVersion}/public.tar.gz";
> -    hash = "sha256-vKfs4Jd8LEtA3aTI+DcJMS0VOErq1IR1eThnMlxiER0=";
> +  headers = fetchgit {
> +    url = "https://pdfium.googlesource.com/pdfium";
> +    # The latest revision on the chromium/${pdfiumVersion} branch
> +    rev = "f6da7d235728aeaff6586d2190badfb4290a9979";

> Do you have any ideas?

We should add a comment to the pdfium-binaries package reminding people to update this revision.
