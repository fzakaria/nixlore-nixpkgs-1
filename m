From: "scribblemaniac" <scribblemaniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pencil2d: enforced media plugin runtime dependencies
Date: Wed, 09 Jul 2025 07:32:36 +0000
Message-ID: <415260.c3051500172@nixpkgs.nixlore.dev>
In-Reply-To: <415260@nixpkgs.nixlore.dev>
References: <415260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415260#issuecomment-3051500172
X-GitHub-Login: scribblemaniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've tested this PR on a fresh ISO (Gnome, Linux 6.12.32, NixOS 25.05.803579.70c74b02eac4) and unfortunately the audio still isn't working during the in-app playback. Same behavior as I've previously described.

The only additional info I can provide is that I tried running it with GST_DEBUG=4 and compared it to doing the same with a working version of Pencil2D on another OS, and what sticks out to me is that there are two identical warnings when using this package that I don't get with the working version:
```
GST_ELEMENT_FACTORY gstelementfactory.c:712:gst_element_factory_make_with_properties: no such element factory "playbin"!
```

Additionally, it does not appear to be loading any plugins aside from `libgstcoreelements` (at least based on the GST_PLUGIN_LOADING info messages), whereas the working version loads lots of plugins (probably a lot more than it needs). I don't know very much about gstreamer, but I'm assuming it would need at least plugins to read the wav format Pencil2D uses internally and to output to whatever sound server the computer is running.
