From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenlive: add rnnoise-plugin
Date: Tue, 06 May 2025 09:49:07 +0000
Message-ID: <402815.c2853935530@nixpkgs.nixlore.dev>
In-Reply-To: <402815@nixpkgs.nixlore.dev>
References: <402815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402815#issuecomment-2853935530
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW The way I've been using kdenlive for years is like this:

```
        (kdenlive.overrideAttrs (prevAttrs: {
          nativeBuildInputs = (prevAttrs.nativeBuildInputs or [ ]) ++ [ makeBinaryWrapper ];
          qtWrapperArgs =
            let
              gst_plugins_all = with gst_all_1; [
                gstreamer
                gst-libav
                gst-plugins-base
                gst-plugins-good
                gst-plugins-bad
              ];
            in
            (prevAttrs.qtWrapperArgs or [ ])
            ++ [
              "--prefix GST_PLUGIN_PATH : ${lib.makeSearchPath "lib/gstreamer-1.0" gst_plugins_all}"
              "--prefix LADSPA_PATH : ${rnnoise-plugin}/lib/ladspa"
            ];
        }))
```

Kdenlive without the plugins is not very useful.  I think the only reasonable "customization" a user would want to make is "enable all the plugins" because having more plugins available doesn't hurt and I doubt any user cares about the closure size of kdenlive.
