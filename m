From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sptlrx: 1.1.0 -> 1.2.2
Date: Sun, 01 Dec 2024 03:22:12 +0000
Message-ID: <360405.rc1864718029@nixpkgs.nixlore.dev>
In-Reply-To: <360405.patch.09b9a5dbabca@nixpkgs.nixlore.dev>
References: <360405@nixpkgs.nixlore.dev> <360405.patch.09b9a5dbabca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360405#discussion_r1864718029
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sptlrx/package.nix b/pkgs/by-name/sp/sptlrx/package.nix
> @@ -2,19 +2,20 @@
> [...]
>    };
>  
> -  vendorHash = "sha256-Ll5jUjpx4165BAE86/z95i4xa8fdKlfxqrUc/gDLqJ0=";
> -
> +  vendorHash = "sha256-pExSQcYjqliZZg/91t52yk6UJ4QCbpToMpONIFUNkwc=";
>    ldflags = [ "-s" "-w" ];
>  
> +  doCheck = false;

```suggestion
  checkFlags =
    let
      skippedTests = [ "TestGetIndex" ];
    in
    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
```

It seems only one tests fails here, so we can use the method described in [this](https://nixos.org/manual/nixpkgs/stable/#ssec-skip-go-tests) section of the manual to skip that one specifically rather than the whole suite
