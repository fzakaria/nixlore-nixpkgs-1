From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: 1.10.16 -> 1.11.3
Date: Sat, 20 Jan 2024 20:17:22 +0000
Message-ID: <282235.rc1460647636@nixpkgs.nixlore.dev>
In-Reply-To: <282235.rc1460240285@nixpkgs.nixlore.dev>
References: <282235@nixpkgs.nixlore.dev> <282235.rc1460240285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282235#discussion_r1460647636
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -64,7 +65,8 @@ let
>      pname = "go-turbo";
>      modRoot = "cli";
>  
> -    vendorHash = "sha256-8quDuT8VwT3B56jykkbX8ov+DNFZwxPf31+NLdfX1p0=";
> +    proxyVendor = true;

I think the better option is to (get upstream to) delete the `go.work` file they added in vercel/turbo#6111. Being a single-module workspace, this has no benefits and is arguably wrong.

Until then, it can be easily circumvented in nixpkgs with something like [this](https://github.com/NixOS/nixpkgs/compare/master...nevivurn:nixpkgs:fix/turbo-1.11.2?expand=1#diff-1749a25f8e5b5e45350b1a62a995646926e8b6addc00d169edd5e80888f56c3fR84).
