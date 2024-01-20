From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: 1.10.16 -> 1.11.3
Date: Sat, 20 Jan 2024 05:53:15 +0000
Message-ID: <282235.rc1460240285@nixpkgs.nixlore.dev>
In-Reply-To: <282235.patch.441d248ded81@nixpkgs.nixlore.dev>
References: <282235@nixpkgs.nixlore.dev> <282235.patch.441d248ded81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282235#discussion_r1460240285
X-GitHub-Login: viraptor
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

Without it fails with:
```
go: -mod may only be set to readonly when in workspace mode, but it is set to "vendor"
```
