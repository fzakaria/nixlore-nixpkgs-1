From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luakit: 2.3.3 -> 2.4.0, add maintainer
Date: Sun, 13 Apr 2025 20:40:08 +0000
Message-ID: <383092.c2800115326@nixpkgs.nixlore.dev>
In-Reply-To: <383092@nixpkgs.nixlore.dev>
References: <383092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383092#issuecomment-2800115326
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into it some more, webrtc plug-in does not even start without libnice element being on `GST_PLUGIN_SYSTEM_PATH_1_0` so I think we can safely ignore stuff depending on `libsoup_2_4` only through `gst_all_1.gst-plugins-bad` without also having `libnice` in `buildInputs` (or propagated from one of the dependencies):

```ShellSession
$ GST_PLUGIN_SYSTEM_PATH_1_0= nix-shell -I nixpkgs=$PWD -p gst_all_1.gstreamer gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad --run 'gst-launch-1.0 webrtcbin'
Setting pipeline to PAUSED ...
ERROR: from element /GstPipeline:pipeline0/GstWebRTCBin:webrtcbin0: Your GStreamer installation is missing a plug-in.
Additional debug info:
../ext/webrtc/gstwebrtcbin.c(154): _have_nice_elements (): /GstPipeline:pipeline0/GstWebRTCBin:webrtcbin0:
libnice elements are not available
ERROR: pipeline doesn't want to preroll.
Failed to set pipeline to PAUSED.
Setting pipeline to NULL ...
Freeing pipeline ...

$ GST_PLUGIN_SYSTEM_PATH_1_0= nix-shell -I nixpkgs=$PWD -p gst_all_1.gstreamer gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad libnice --run 'gst-launch-1.0 webrtcbin'
Setting pipeline to PAUSED ...
Pipeline is live and does not need PREROLL ...
Pipeline is PREROLLED ...
Setting pipeline to PLAYING ...
New clock: GstSystemClock
^Chandling interrupt.
Interrupt: Stopping pipeline ...
Execution ended after 0:00:05.766099953
Setting pipeline to NULL ...
Freeing pipeline ...
```
