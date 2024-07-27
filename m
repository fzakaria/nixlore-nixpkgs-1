From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: drop nvidia-vaapi-driver from 32bit drivers
Date: Sat, 27 Jul 2024 17:11:21 +0000
Message-ID: <330455.r2203210926@nixpkgs.nixlore.dev>
In-Reply-To: <330455@nixpkgs.nixlore.dev>
References: <330455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330455#pullrequestreview-2203210926
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nvidia-vaapi-driver is designed to work with firefox which is 64bit only

Are you sure that `nvidia-vaapi-driver` has no uses other than Firefox?
According to the [wikipedia article on `VA-API`](https://en.wikipedia.org/wiki/Video_Acceleration_API):

> Video Acceleration API (VA-API) is an [open source](https://en.wikipedia.org/wiki/Open_source) [application programming interface](https://en.wikipedia.org/wiki/Application_programming_interface) that allows applications such as [VLC media player](https://en.wikipedia.org/wiki/VLC_media_player) or [GStreamer](https://en.wikipedia.org/wiki/GStreamer) to use hardware video acceleration capabilities, usually provided by the [graphics processing unit](https://en.wikipedia.org/wiki/Graphics_processing_unit) (GPU).

Maybe try conditionally enabling the 32 bit package instead?

``` nix
hardware.graphics =
  {
    extraPackages = [ pkgs.nvidia-vaapi-driver ];
  }
  // lib.optionalAttrs stdenv.isi686 {
    extraPackages32 = [ pkgs.pkgsi686Linux.nvidia-vaapi-driver ];
  };
```
