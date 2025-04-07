From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix khelpcenter manpages
Date: Mon, 07 Apr 2025 11:32:16 +0000
Message-ID: <389602.rc2031045846@nixpkgs.nixlore.dev>
In-Reply-To: <389602.rc2011332874@nixpkgs.nixlore.dev>
References: <389602@nixpkgs.nixlore.dev> <389602.rc2011332874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389602#discussion_r2031045846
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kio-extras/default.nix b/pkgs/kde/gear/kio-extras/default.nix
> @@ -19,6 +19,10 @@
>  mkKdeDerivation {
>    pname = "kio-extras";
>  
> +  patches = [
> +    # An upstream merge request is pending for this https://invent.kde.org/network/kio-extras/-/merge_requests/422
> +    ./add-nixos-man-db-config-path.patch

No, we can just vendor it for a release, but what I do want to wait for is 25.04 release, so we don't add more rebuilds than necessary.
