From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kservice: don't overresolve symlinks when generating sycoca
Date: Sun, 31 Mar 2024 13:34:42 +0000
Message-ID: <300436.rc1545671658@nixpkgs.nixlore.dev>
In-Reply-To: <300436.rc1545649801@nixpkgs.nixlore.dev>
References: <300436@nixpkgs.nixlore.dev> <300436.rc1545649801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300436#discussion_r1545671658
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kservice/default.nix b/pkgs/kde/frameworks/kservice/default.nix
> @@ -4,8 +4,10 @@ mkKdeDerivation {
>  
>    patches = [
>      # follow symlinks when generating sycoca
> -    # FIXME(later): upstream
>      ./qdiriterator-follow-symlinks.patch
> +    # but not too much
> +    ./dont-overresolve-symlinks.patch
> +    # FIXME(later): upstream?

Assuming it works, which I'm pretty sure it doesn't.
