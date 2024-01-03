From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.legacy_390: fix bug
Date: Wed, 03 Jan 2024 13:08:13 +0000
Message-ID: <277694.rc1440434524@nixpkgs.nixlore.dev>
In-Reply-To: <277694.patch.50bfc776d4e8@nixpkgs.nixlore.dev>
References: <277694@nixpkgs.nixlore.dev> <277694.patch.50bfc776d4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277694#discussion_r1440434524
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -117,6 +117,14 @@ rec {
>      persistencedSha256 = "sha256-NuqUQbVt80gYTXgIcu0crAORfsj9BCRooyH3Gp1y1ns=";
>  
>      broken = kernel.kernelAtLeast "6.2";
> +
> +    # fixes the bug described in https://bbs.archlinux.org/viewtopic.php?pid=2083439#p2083439
> +    # see https://bbs.archlinux.org/viewtopic.php?pid=2083651#p2083651
> +    # and https://bbs.archlinux.org/viewtopic.php?pid=2083699#p2083699
> +    postInstall = ''

Shouldn't `$lib32/lib/tls` also be affected by this problem?
