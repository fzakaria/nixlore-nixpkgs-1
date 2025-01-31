From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pypdfium2: pin to git revision
Date: Fri, 31 Jan 2025 18:43:07 +0000
Message-ID: <378177.rc1937764569@nixpkgs.nixlore.dev>
In-Reply-To: <378177.rc1936655090@nixpkgs.nixlore.dev>
References: <378177@nixpkgs.nixlore.dev> <378177.rc1936655090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378177#discussion_r1937764569
X-GitHub-Login: booxter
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

Update script would fetch the pdfiumVersion branch from the git and pick the tip revision. This is great and would help bumping the revision for pypdfium2. Can we also force pdfium2 derivation to run the update script for pypdfium2 to make sure both are in sync? Otherwise, until the next update script execution happens, these two packages may be out of sync. (The comment as @dotlambda suggests would definitely help; I wonder if there's a way to go further and enforce lockstep updates?)
