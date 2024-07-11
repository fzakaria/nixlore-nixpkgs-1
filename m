From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernel updates for 2024-07-11
Date: Thu, 11 Jul 2024 15:05:44 +0000
Message-ID: <326290.rc1674176648@nixpkgs.nixlore.dev>
In-Reply-To: <326290.rc1674152854@nixpkgs.nixlore.dev>
References: <326290@nixpkgs.nixlore.dev> <326290.rc1674152854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326290#discussion_r1674176648
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened/update.py b/pkgs/os-specific/linux/kernel/hardened/update.py
> @@ -158,7 +158,7 @@ def find_asset(filename: str) -> str:
>  
>  def parse_version(version_str: str) -> Version:
>      version: Version = []
> -    for component in re.split('\.|\-', version_str):
> +    for component in re.split(r'\.|\-', version_str):

It was never correct, but older Pythons quietly accepted it, and 3.12 at least warns.
