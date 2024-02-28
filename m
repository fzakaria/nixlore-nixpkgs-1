From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: some more fixes and improvements
Date: Wed, 28 Feb 2024 21:31:04 +0000
Message-ID: <291655.c1969953976@nixpkgs.nixlore.dev>
In-Reply-To: <291655@nixpkgs.nixlore.dev>
References: <291655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291655#issuecomment-1969953976
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TF was disabled because the transitive closure included an insecure package at that time and would have been unreasonably humongous (even for ffmpeg-full standards) while only enabling a feature that you would only expect in a specialised package variant. (For reference, the AUR's ffmpeg-full also explicitly disables TF.)

As for the others, your guess is as good as mine. I inherited these defaults.  
My approach during the merge of ffmpeg and ffmpeg-full was to make their derivations as similar to their previous derivations as reasonably possible. This is also the reason why some things that should obviously be enabled in regular ffmpeg such as `ffplay` are only in ffmpeg-full; I haven't gotten around to cleaning that up.
