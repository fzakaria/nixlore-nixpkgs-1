From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: init at 0.3.0
Date: Thu, 21 Nov 2024 20:53:20 +0000
Message-ID: <357976.rc1852875830@nixpkgs.nixlore.dev>
In-Reply-To: <357976.patch.f14c946931a6@nixpkgs.nixlore.dev>
References: <357976@nixpkgs.nixlore.dev> <357976.patch.f14c946931a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357976#discussion_r1852875830
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  nativeBuildInputs = [
> +    libunwind
> +    gst_all_1.gstreamermm
> +    orc
> +  ];

```suggestion
  strictDeps = true;

  buildInputs = [
    gst_all_1.gst-plugins-base
  ];
```

Using `strictDeps = true;` will reveal that these dependenies do not belong in `nativeBuildInputs`, since they are not build-time-only dependencies.

Also, even though there are warnings about the `libunwind` and `orc` .pc files not being found, they are not errors, so `libunwind` and `orc` doesn't *need* to be added here.


Looking in the pkg-config errors you might have seen that these were not found:
`gstreamer-1.0.pc`
`gstreamer-app-1.0.pc`



Using `nix-locate` (from the `nix-index` project) to search nixpkgs outputs, we can find that
`gstreamer-1.0.pc` is inside `gst_all_1.gstreamer`
and
`gstreamer-app-1.0.pc` is inside `gst_all_1.gst-plugins-base` 

`gst_all_1.gst-plugins-base` propagates 
`gst_all_1.gstreamer` so only using `gst_all_1.gst-plugins-base` is enough.

Your solution of using `gst_all_1.gstreamermm` only worked because it propagates `gst_all_1.gst-plugins-base`
