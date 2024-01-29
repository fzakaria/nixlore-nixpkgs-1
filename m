From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio3_{9,8}: fix build
Date: Mon, 29 Jan 2024 09:44:15 +0000
Message-ID: <284481.rc1469322412@nixpkgs.nixlore.dev>
In-Reply-To: <284481.patch.b688bda73b89@nixpkgs.nixlore.dev>
References: <284481@nixpkgs.nixlore.dev> <284481.patch.b688bda73b89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284481#discussion_r1469322412
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31666,12 +31666,13 @@ with pkgs;
>        };
>      };
>    };
> -  gnuradio3_8 = disable-warnings-if-gcc13 (callPackage ../applications/radio/gnuradio/wrapper.nix {

In my local testings I noticed that if `disable-warnings-if-gcc13` would have been applied to the unwrapped derivation, it would have worked. @chuangzhu do you have strong preference to using gcc12 vs disabling gcc13 warnings?
