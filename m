From: "TessyJames28" <TessyJames28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libvlc (plugins.dat)
Date: Sun, 06 Apr 2025 07:36:25 +0000
Message-ID: <393651.c2781286378@nixpkgs.nixlore.dev>
In-Reply-To: <393651@nixpkgs.nixlore.dev>
References: <393651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393651#issuecomment-2781286378
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @alois31, have you tried to sort the plugins generated during the build. That is instead of sorting it directly on the source code, leave the code to run and generate the plugin during build. Then sort the generated plugins (the *.so file) and pass the sorted file to the plugin.dat to ensure a consistent file ordering. That way, we can avoid the segmentation fault error. I don't know if that makes sense.

I will try and implement that on by end and see the result. However, for some reason, my modification doesn't reflect on my build. Even when I work on arandr. I didn't see any changes. @raboof implemented the patch on his end and confirmed that it worked whereas nothing was showing on mine. But will see what I can get though.
