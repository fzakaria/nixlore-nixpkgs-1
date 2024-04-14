From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl-sdr: refactor, add rtl-sdr-blog and set it as default
Date: Sun, 14 Apr 2024 17:39:47 +0000
Message-ID: <304063.rc1564830219@nixpkgs.nixlore.dev>
In-Reply-To: <304063.patch.5fc24e78088e@nixpkgs.nixlore.dev>
References: <304063@nixpkgs.nixlore.dev> <304063.patch.5fc24e78088e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304063#discussion_r1564830219
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34484,7 +34484,12 @@ with pkgs;
>  
>    rtl-ais = callPackage ../applications/radio/rtl-ais { };
>  
> -  rtl-sdr = callPackage ../applications/radio/rtl-sdr { };
> +  inherit (callPackages ../applications/radio/rtl-sdr{})

There should be a space between the callPackage path argument and the empty attrset.
