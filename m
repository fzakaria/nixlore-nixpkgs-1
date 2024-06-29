From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convmv: add Darwin support, reformat & migrate to pkgs/by-name
Date: Sat, 29 Jun 2024 03:56:19 +0000
Message-ID: <321858.rc1659517716@nixpkgs.nixlore.dev>
In-Reply-To: <321858.rc1659508373@nixpkgs.nixlore.dev>
References: <321858@nixpkgs.nixlore.dev> <321858.rc1659508373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321858#discussion_r1659517716
X-GitHub-Login: al3xtjames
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

I'm not really familiar with`outputsToInstall`. Do we need to set it even if the only other output is `man`? https://github.com/NixOS/nixpkgs/blob/f1680774340d5443a1409c3421ced84ac1163ba9/pkgs/stdenv/generic/make-derivation.nix#L310-L320
