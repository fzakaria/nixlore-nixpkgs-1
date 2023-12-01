From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg always throws segmentation fault at conversion
Date: Fri, 01 Dec 2023 11:35:49 +0000
Message-ID: <271313.c1835954619@nixpkgs.nixlore.dev>
In-Reply-To: <271313@nixpkgs.nixlore.dev>
References: <271313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271313#issuecomment-1835954619
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With that video, I too can reproduce. Simple reproducer:

    nix run github:nixos/nixpkgs/8fe28ecb250fcd75ff53ebd46a04f4ca952896f0#ffmpeg -- -i https://www.larmoire.info/jellyfish/media/jellyfish-3-mbps-hd-h264.mkv video.mp4

Let's try and break this down. Decoding works:

    nix run github:nixos/nixpkgs/8fe28ecb250fcd75ff53ebd46a04f4ca952896f0#ffmpeg -- -i https://www.larmoire.info/jellyfish/media/jellyfish-3-mbps-hd-h264.mkv -f null /dev/null

Encoding an empty video breaks:

    nix run github:nixos/nixpkgs/8fe28ecb250fcd75ff53ebd46a04f4ca952896f0#ffmpeg -- -f rawvideo -r 30 -s 1920x1080 -i /dev/zero -f h264 -y /dev/null

Then x264 directly also breaks (cc @tadeokondrak)

    nix run github:nixos/nixpkgs/8fe28ecb250fcd75ff53ebd46a04f4ca952896f0#x264 -- --input-res 1920x1080 /dev/zero -o /dev/null

Changing stdenv back to llvmPackages_11.stdenv doesn't help running x264 directly as you've found... This is all very weird. cc @reckenrode, do you have any ideas?
