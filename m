From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cloud ddns package
Date: Fri, 04 Jul 2025 05:20:57 +0000
Message-ID: <422214.rc2184442001@nixpkgs.nixlore.dev>
In-Reply-To: <422214.patch.e6b97449daa8@nixpkgs.nixlore.dev>
References: <422214@nixpkgs.nixlore.dev> <422214.patch.e6b97449daa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422214#discussion_r2184442001
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloud-ddns/package.nix b/pkgs/by-name/cl/cloud-ddns/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildGoModule rec {
> +  pname = "cloud-ddns";
> +  version = "0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "jason-m";
> +    repo = pname;
> +    rev = "70b82c9";

You have tags, use them
```suggestion
    tag = "v${finalAttrs.version}";
```
(also do not use shortened rev hashes, in large repos, like Nixpkgs and the kernel, they become very ambiguous)
