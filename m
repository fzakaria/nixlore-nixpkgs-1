From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Hardened Kernel updates for 2024-09-22
Date: Sun, 22 Sep 2024 16:09:18 +0000
Message-ID: <343751.rc1770586185@nixpkgs.nixlore.dev>
In-Reply-To: <343751.patch.60623de0b351@nixpkgs.nixlore.dev>
References: <343751@nixpkgs.nixlore.dev> <343751.patch.60623de0b351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343751#discussion_r1770586185
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened/update.py b/pkgs/os-specific/linux/kernel/hardened/update.py
> @@ -145,7 +145,7 @@ def find_asset(filename: str) -> str:
>      if not sig_ok:
>          return None
>  
> -    kernel_ver = re.sub(r"(.*)(-hardened[\d]+)$", r'\1', release_info.release.tag_name)
> +    kernel_ver = re.sub(r"v?(.*)(-hardened[\d]+)$", r'\1', release_info.release.tag_name)

fwiw is this even necessary? There's no `^` at the start of the regex.
