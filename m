From: "rhododendrox" <rhododendrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Fri, 08 Dec 2023 11:28:18 +0000
Message-ID: <269415.c1847015465@nixpkgs.nixlore.dev>
In-Reply-To: <269415@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#issuecomment-1847015465
X-GitHub-Login: rhododendrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For all tests I use the same command as before.

Regarding version 5.1.3 I get this error for both binaries (the one from nixos-unstable end the one from this pr)
```
[AVHWFramesContext @ 0x402eac0] There are no supported modifiers for the given sw_format
[Parsed_hwupload_0 @ 0x413a680] Failed to configure output pad on Parsed_hwupload_0
Error reinitializing filters!
Failed to inject frame into filter network: Invalid argument
Error while processing the decoded data for stream #0:0
Conversion failed!
```
On the other hand version 6.0 from nixos-unstable and this pr throws the following error.
```
Device creation failed: -12.
Failed to set value 'vulkan' for option 'init_hw_device': Cannot allocate memory
Error parsing global options: Cannot allocate memory
```
This is not a problem though because updating to ffmpeg 6.1 (as it has already happened) fixes the issue.

IMO we should keep libplacebo pinned for ffmpeg < 6.1 as it's needed for jellyfin-ffmpeg.
