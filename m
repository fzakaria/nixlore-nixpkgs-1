From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 30 Apr 2024 22:08:02 +0000
Message-ID: <268378.rc1585594891@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1585594891
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/fetch-model.nix b/pkgs/by-name/co/comfyui/fetch-model.nix

I could use some guidance on how to best make this utility available.  `fetchModel` seems inappropriately generic so I will likely rename it to `fetchComfyUiModel` or something similar.   Should it be its own package?  Alternatively I could see about doing some magic for this so this is completely hidden.

Right now, to use it the consumer must do:

``` nix
        dreamshaper-xl-fp16 = (fetchModel {
          url = "https://civitai.com/api/download/models/351306";
          format = "safetensors";
          sha256 = "sha256-RJazbUi/18/k5dvONIXbVnvO+ivvcjjSkNvUVhISUIM=";
        });
```

But maybe we could make this work:

``` nix
        dreamshaper-xl-fp16 = {
          url = "https://civitai.com/api/download/models/351306";
          format = "safetensors";
          sha256 = "sha256-RJazbUi/18/k5dvONIXbVnvO+ivvcjjSkNvUVhISUIM=";
        };
```

And then make it clear in documentation that additional parameters are passed directly to `pkgs.fetchurl`.

Thoughts?
