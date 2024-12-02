From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sptlrx: 1.1.0 -> 1.2.2
Date: Mon, 02 Dec 2024 19:57:23 +0000
Message-ID: <360405.rc1866531242@nixpkgs.nixlore.dev>
In-Reply-To: <360405.patch.09b9a5dbabca@nixpkgs.nixlore.dev>
References: <360405@nixpkgs.nixlore.dev> <360405.patch.09b9a5dbabca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360405#discussion_r1866531242
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sptlrx/package.nix b/pkgs/by-name/sp/sptlrx/package.nix
> @@ -2,19 +2,25 @@
> [...]
> -  vendorHash = "sha256-Ll5jUjpx4165BAE86/z95i4xa8fdKlfxqrUc/gDLqJ0=";
> +  vendorHash = "sha256-pExSQcYjqliZZg/91t52yk6UJ4QCbpToMpONIFUNkwc=";
>  
>    ldflags = [ "-s" "-w" ];
>  
> +  checkFlags =
> +    let
> +      skippedTests = [ "TestGetIndex" ];

```suggestion
      # Requires network access
      skippedTests = [ "TestGetIndex" ];
```
It's considered good practice to leave a comment about why tests are disabled so it's easier for other people making changes in the future. Not a blocker, though
