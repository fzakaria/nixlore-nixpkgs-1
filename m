From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 27 Nov 2024 09:33:12 +0000
Message-ID: <357383.rc1860313935@nixpkgs.nixlore.dev>
In-Reply-To: <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1860313935
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/package.nix b/pkgs/by-name/ni/nixos-render-docs-redirects/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  python3,
> +  redirectsFile ? ./.,

It appears more sensible to me to make that either mandatory or fully optional, because right now the default will just not do the right thing. As it stands, there is no way to know how to use it except reading the code, but when misued it should at least throw an error message that gives a hint at where the intervention must happen (at the moment the error would come from within the script, and that's not helpful because that's not where you'd have to fix it).
