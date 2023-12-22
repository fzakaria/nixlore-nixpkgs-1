From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glide-media-player: init at 0.6.1
Date: Fri, 22 Dec 2023 17:43:41 +0000
Message-ID: <275391.c1867933084@nixpkgs.nixlore.dev>
In-Reply-To: <275391@nixpkgs.nixlore.dev>
References: <275391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275391#issuecomment-1867933084
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's your error output? For me it's
> 
> ```
> Internal player error: Error from element /GstPlayBin:playbin/GstURIDecodeBin:uridecodebin0/GstCurlHttpSrc:source: GStreamer encountered a general stream error.
> Internal data flow error.
> ../libs/gst/base/gstbasesrc.c(2772): gst_base_src_get_range (): /GstPlayBin:playbin/GstURIDecodeBin:uridecodebin0/GstCurlHttpSrc:source:
> Subclass GstCurlHttpSrc neither returned a buffer nor submitted a buffer list from its create function
> bye!
> ```
> 
> And it didn't work even after your advised modifications.

might need to remove the cache as it blacklists bad pluggins.

```console
rm -rf ~/.cache/gstreamer-1.0
```
