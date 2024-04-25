From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-fluent: init at 0.4.0-unstable-2024-03-30
Date: Thu, 25 Apr 2024 13:39:20 +0000
Message-ID: <306534.rc1579491924@nixpkgs.nixlore.dev>
In-Reply-To: <306534.patch.df8f8331a73e@nixpkgs.nixlore.dev>
References: <306534@nixpkgs.nixlore.dev> <306534.patch.df8f8331a73e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306534#discussion_r1579491924
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-fluent/package.nix b/pkgs/by-name/fc/fcitx5-fluent/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Reverier-Xu";
> +    repo = "Fluent-fcitx5";
> +    rev = "dc98bc13e8eadabed7530a68706f0a2a0a07340e";
> +    hash = "sha256-d1Y0MUOofBxwyeoXxUzQHrngL1qnL3TMa5DhDki7Pk8=";
> +  };
> +
> +  installPhase = ''

There are some files with identical hashes, can we link them to one file, like 
https://github.com/berberman/flakes/blob/ca2e8d56b05cfb17039bd679ce8efdf56531f9d6/packages/fcitx5-material-color/default.nix#L14-L15

```
❯ sha1sum */*.png | sort
6933eb3a21a3c035ced6266e99a26e41e3032b3d  FluentDark/arrow.png
6933eb3a21a3c035ced6266e99a26e41e3032b3d  FluentDark/next.png
6933eb3a21a3c035ced6266e99a26e41e3032b3d  FluentDark-solid/arrow.png
6933eb3a21a3c035ced6266e99a26e41e3032b3d  FluentDark-solid/next.png
6933eb3a21a3c035ced6266e99a26e41e3032b3d  FluentLight/arrow.png
6933eb3a21a3c035ced6266e99a26e41e3032b3d  FluentLight/next.png
6933eb3a21a3c035ced6266e99a26e41e3032b3d  FluentLight-solid/arrow.png
6933eb3a21a3c035ced6266e99a26e41e3032b3d  FluentLight-solid/next.png
7485dba96bc5063d90f9ec6b552b39d9f8f4142d  FluentDark/back.png
7485dba96bc5063d90f9ec6b552b39d9f8f4142d  FluentDark-solid/back.png
7485dba96bc5063d90f9ec6b552b39d9f8f4142d  FluentLight/back.png
7485dba96bc5063d90f9ec6b552b39d9f8f4142d  FluentLight-solid/back.png
919b48cde5d9e69bf555b65672f12bbd3f0b9db2  FluentDark/panel.png
a9c4040b0ee110fd923199b387873056b0634ec8  FluentDark-solid/panel.png
c1640020c60a60a70414736f03833780022b9067  FluentDark/radio.png
c1640020c60a60a70414736f03833780022b9067  FluentDark-solid/radio.png
c1640020c60a60a70414736f03833780022b9067  FluentLight/radio.png
c1640020c60a60a70414736f03833780022b9067  FluentLight-solid/radio.png
d81c207c87e6595a4a56ce7fda9b0bebcf214146  FluentLight/panel.png
dac73f3f9604fc97394c19a29cf11401e90ee1f8  FluentLight-solid/panel.png
```
