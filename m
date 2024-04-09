From: "j-brn" <j-brn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] looking-glass-client: B6 -> B7-rc1
Date: Tue, 09 Apr 2024 12:37:30 +0000
Message-ID: <295287.rc1557562558@nixpkgs.nixlore.dev>
In-Reply-To: <295287.rc1538071121@nixpkgs.nixlore.dev>
References: <295287@nixpkgs.nixlore.dev> <295287.rc1538071121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295287#discussion_r1557562558
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -43,35 +45,39 @@ let
> [...]
> +    sha256 = "sha256-ne1Q+67+P8RHcTsqdiSSwkFf0g3pSNT91WN/lsSzssU=";
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # Fix failing cmake assertion when disabling X11 whithout explicitly enabling Wayland.
> +    ./0001-client-cmake-move-X11-config-directives-to-displayse.patch
> +  ];

I already played around with the available options before, but I couldn't get it to apply this way. Maybe I did something wrong though
