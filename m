From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convmv: add Darwin support, reformat & migrate to pkgs/by-name
Date: Mon, 01 Jul 2024 05:20:53 +0000
Message-ID: <321858.rc1660473085@nixpkgs.nixlore.dev>
In-Reply-To: <321858.rc1659508373@nixpkgs.nixlore.dev>
References: <321858@nixpkgs.nixlore.dev> <321858.rc1659508373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321858#discussion_r1660473085
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/convmv/package.nix b/pkgs/by-name/co/convmv/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  dontPatchShebangs = true;
> +
> +  meta = with lib; {
> +    description = "Converts filenames from one encoding to another";
> +    downloadPage = "https://www.j3e.de/linux/convmv/";
> +    license = with licenses; [ gpl2Only gpl3Only ];
> +    maintainers = with maintainers; [ al3xtjames ];

Please disregard my recommendation, @al3xtjames. It appears that `outputsToInstall` is rarely used (about ~50 references of it are found in nixpkgs using `nix run nixpkgs#silver-searcher -- -l outputsToInstall | wc -l`) and it is likely going to be deprecated (see #255909).
