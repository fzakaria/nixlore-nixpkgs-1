From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add aarch64-linux
Date: Mon, 13 Jan 2025 20:40:16 +0000
Message-ID: <373536.rc1913780344@nixpkgs.nixlore.dev>
In-Reply-To: <373536.rc1913756125@nixpkgs.nixlore.dev>
References: <373536@nixpkgs.nixlore.dev> <373536.rc1913756125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373536#discussion_r1913780344
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -10,20 +10,32 @@ let
> [...]
> +    x86_64-linux = fetchurl {
> +      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.44.11-build-250103fqxdt5u9z-x86_64.AppImage";
> +      hash = "sha256-eOZuofnpED9F6wic0S9m933Tb7Gq7cb/v0kRDltvFVg=";
> +    };
> +    aarch64-linux = fetchurl {
> +      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.44.11-build-250103fqxdt5u9z-arm64.AppImage";
> +      hash = "sha256-mxq7tQJfDccE0QsZDZbaFUKO0Xc141N00ntX3oEYRcc=";
> +    };

I'm curious why you're recommending I split out the hashes. Is that because you're constructing the URL with `archLabel` below?
