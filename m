From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmorRulesFromClosure: include lib64
Date: Thu, 05 Sep 2024 10:56:07 +0000
Message-ID: <339543.rc1745247719@nixpkgs.nixlore.dev>
In-Reply-To: <339543.rc1743831485@nixpkgs.nixlore.dev>
References: <339543@nixpkgs.nixlore.dev> <339543.rc1743831485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339543#discussion_r1745247719
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -328,8 +328,10 @@ let
>          # Note that not all libraries are prefixed with "lib",
>          # eg. glibc-2.30/lib/ld-2.30.so
>          "mr $path/lib/**.so*"
> +        "mr $path/lib64/**.so*"

AppArmor usually resolves symlinks when finding a file
