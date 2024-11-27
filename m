From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 27 Nov 2024 09:51:15 +0000
Message-ID: <357383.rc1860344114@nixpkgs.nixlore.dev>
In-Reply-To: <357383.rc1860313935@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.rc1860313935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1860344114
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/package.nix b/pkgs/by-name/ni/nixos-render-docs-redirects/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  python3,
> +  redirectsFile ? ./.,

Yeah, that isn't write at all and was a temp fix. Making it mandatory doesn't make sense under the `pkgs/by-name` flow. So, we can make it optional and throw an error from package.nix? That would mean the package is always broken. So the answer is to throw an error during runtime, is there a better place to do that than the script itself? I'm out of ideas
