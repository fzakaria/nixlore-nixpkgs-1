From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debase: init at 2
Date: Fri, 05 Jul 2024 15:20:39 +0000
Message-ID: <318702.rc1666926325@nixpkgs.nixlore.dev>
In-Reply-To: <318702.patch.162acc638ece@nixpkgs.nixlore.dev>
References: <318702@nixpkgs.nixlore.dev> <318702.patch.162acc638ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318702#discussion_r1666926325
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2217,6 +2217,8 @@ with pkgs;
>  
>    delta = darwin.apple_sdk_11_0.callPackage ../applications/version-management/delta { };
>  
> +  debase = darwin.apple_sdk_11_0.callPackage ../applications/version-management/debase { };

```suggestion
  debase = callPackage ../by-name/de/debase { inherit (darwin.apple_sdk_11_0) stdenv; };
```

This will allow putting in `by-name`
