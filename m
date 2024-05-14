From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trayscale: restrict to linux platform
Date: Tue, 14 May 2024 10:46:54 +0000
Message-ID: <311622.rc1599802953@nixpkgs.nixlore.dev>
In-Reply-To: <311622.rc1599793645@nixpkgs.nixlore.dev>
References: <311622@nixpkgs.nixlore.dev> <311622.rc1599793645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311622#discussion_r1599802953
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/trayscale/default.nix b/pkgs/applications/networking/trayscale/default.nix
> @@ -2,6 +2,7 @@
>  , buildGoModule
>  , fetchFromGitHub
>  , pkg-config
> +, platforms

It looks like it doesn't
```
 nix eval github:NixOS/nixpkgs/1151a9e02ef0647bc8ea5dd756d10079d07708a7#trayscale.meta.platforms --json
error: attribute 'linux' missing
       at /nix/store/g1r41yn24klbggpnr092j81n9gkdc3mn-source/pkgs/applications/networking/trayscale/default.nix:56:17:
           55|     mainProgram = "trayscale";
           56|     platforms = platforms.linux;
             |                 ^
           57|   };
```
