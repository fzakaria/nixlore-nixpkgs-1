From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: fix cross-compilation from darwin
Date: Fri, 24 Nov 2023 21:43:54 +0000
Message-ID: <269724.rc1404653069@nixpkgs.nixlore.dev>
In-Reply-To: <269724.patch.4eed370ae917@nixpkgs.nixlore.dev>
References: <269724@nixpkgs.nixlore.dev> <269724.patch.4eed370ae917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269724#discussion_r1404653069
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
> @@ -26,6 +26,12 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  # Case-insensitivity workaround for https://github.com/linux-pam/linux-pam/issues/569
> +  prePatch = lib.optionalString stdenv.buildPlatform.isDarwin ''
> +    rm CHANGELOG
> +    touch ChangeLog

I don't understand why `rm CHANGELOG` doesn't fix this on its own. I assumed [autogen.sh](https://github.com/linux-pam/linux-pam/blob/6619819487f9da20a0e6f70aaa92c422d1e6f124/autogen.sh) would have re-created it with the correct case. Oh well.
