From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud Memories App logging multiple errors and automatic indexing does not work
Date: Mon, 30 Sep 2024 20:50:28 +0000
Message-ID: <345267.c2384121551@nixpkgs.nixlore.dev>
In-Reply-To: <345267@nixpkgs.nixlore.dev>
References: <345267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345267#issuecomment-2384121551
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the code here is... kinda interesting: https://github.com/pulsejet/memories/blob/13b81d02955195a6dde6603eee4d48abd0ed8698/lib/Service/BinExt.php#L120C32-L120C58

If `memories.exiftool_no_local` is `true`, it does `perl ...` which may be one explanation (no perl in $PATH of the service).

Given https://github.com/pulsejet/memories/blob/13b81d02955195a6dde6603eee4d48abd0ed8698/lib/Service/BinExt.php#L108-L110

it should work if `memories.exiftool_no_local` is `false` and `memories.exiftool` points to `lib.getExe pkgs.exiftool`. Both values can be set via `services.nextcloud.settings`.

Can you report if that solves your problem, please?

But, what a mess. We should probably patch out the entire hackery in there and make it use `pkgs.exiftool`.
