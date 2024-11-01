From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snet: disable flaky test and other enhancements
Date: Fri, 01 Nov 2024 17:53:46 +0000
Message-ID: <347643.rc1826128176@nixpkgs.nixlore.dev>
In-Reply-To: <347643.patch.35cc8ee6c685@nixpkgs.nixlore.dev>
References: <347643@nixpkgs.nixlore.dev> <347643.patch.35cc8ee6c685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347643#discussion_r1826128176
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snet/package.nix b/pkgs/by-name/sn/snet/package.nix
> @@ -13,6 +17,9 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-dubmCLeD8Fwe1msfLN+5WzdbFkfTRnZDU3F49gjWTS4=";
>  
> +  # flaky test, random failures
> +  checkFlags = [ "-skip=TestBloomfilter" ];
> +
>    meta = with lib; {

```suggestion
  meta = {
```
Add `lib.` below.
