From: "TessyJames28" <TessyJames28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libvlc (plugins.dat)
Date: Mon, 07 Apr 2025 10:36:40 +0000
Message-ID: <393651.c2782870985@nixpkgs.nixlore.dev>
In-Reply-To: <393651@nixpkgs.nixlore.dev>
References: <393651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393651#issuecomment-2782870985
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah I didn't realize you were still not seeing the effects of your changes. We should figure that out. I suspect you are building things with nix-build '<nixpkgs>' -A libvlc, is that correct? And you a nixpkgs checkout where you're making changes? It could be more reliable to do nix-build /path/to/nixpkgs -A libvlc instead (perhaps '<nixpkgs>' is not pointing to the copy you're editing)

Thanks @raboof ! I finally realized that late yesterday. Currently running the final test and will soon pr it. I managed to create a postInstall to sort the plugins.dat file which was causing the nondeterminism issue.

Based on @alois31 experience of sorting the plugin list by path prior to CacheSave call and the segmentation fault experienced. I decided to sort the plugins by path after they have be ordered per the filesystem. I had to create a temporary directory and store the plugin outside nix build environment because of the issues I faced with the vlc-cache-gen not being able to generate the temporary plugins.dat file that's already sorted. I used a symlink to for the sorted files to point to the original one created by the file system ordering just in case there's any dependencies we are not aware of. And then copy the temporary sorted plugins.dat to replace the original one.

I have built multiple times and no .check file has been generated again. I will PR now wo you can test on your own end.

Thanks
