From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kahip: init at 3.18
Date: Sun, 20 Apr 2025 16:10:23 +0000
Message-ID: <400133.rc2051757330@nixpkgs.nixlore.dev>
In-Reply-To: <400133.patch.9c1b7551e61a@nixpkgs.nixlore.dev>
References: <400133@nixpkgs.nixlore.dev> <400133.patch.9c1b7551e61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400133#discussion_r2051757330
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kahip/package.nix b/pkgs/by-name/ka/kahip/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    repo = "KaHIP";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-l8DhVb2G6pQQcH3Wq4NsKw30cSK3sG+gCYRdpibw4ZI=";
> +  };
> +
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/KaHIP/KaHIP/pull/156/commits/2fac22521e8c0e484d7bd27acf485cf2a0decfff.patch";

Switch this to upstream commit url. Add `?full_index=1` beind `.patch` (this is a requirement for fetchpatch2).
Also regenerate hash.
