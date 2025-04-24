From: "ChocolateLoverRaj" <ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ytdownloader: ffprobe and ffmpeg not found
Date: Thu, 24 Apr 2025 02:25:29 +0000
Message-ID: <401295.c2826050577@nixpkgs.nixlore.dev>
In-Reply-To: <401295@nixpkgs.nixlore.dev>
References: <401295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401295#issuecomment-2826050577
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chewblacka ~~my guess is this is caused by outdated code at https://github.com/NixOS/nixpkgs/blob/dc2bfd8f77f0d64066fbea349f77cd4c19e6be36/pkgs/by-name/yt/ytdownloader/package.nix#L55-L65. And I think it can be fixed more easily now just by adding `--ffmpeg-location` to the launch command.~~

actually no, looks like the GUI app passes `--ffmpeg-location` itself to the actual downloader CLI, and it is not an input that this app takes as a launch option.
