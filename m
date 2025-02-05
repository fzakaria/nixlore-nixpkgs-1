From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: cannot open shared library libasound_module_pcm_pulse.so
Date: Wed, 05 Feb 2025 23:05:52 +0000
Message-ID: <379711.c2638232346@nixpkgs.nixlore.dev>
In-Reply-To: <379711@nixpkgs.nixlore.dev>
References: <379711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379711#issuecomment-2638232346
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might need to change this line to `alsa-lib-with-plugins`, since it appears this is Chromium itself calling for the library

https://github.com/NixOS/nixpkgs/blob/a5e64d4b5c9e97b9d40b2c4078df36a2b7993fc9/pkgs/applications/networking/browsers/chromium/common.nix#L407

and `alsa-lib` doesn't have this path

```
alsa-lib-with-plugins.out                             0 s /nix/store/lynmmdvmd2h1wi5qay31qh2zsf6vhq3b-alsa-lib-1.2.13/lib/alsa-lib/libasound_module_pcm_pulse.so
```
