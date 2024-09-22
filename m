From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 22 Sep 2024 13:49:30 +0000
Message-ID: <308097.c2366797596@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2366797596
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @LuNeder Ok so here's basically what I found: 20.8.1 on Desktop actually works with 20.11.0 (on the headset, which is really strange, it shouldn't work like that 😕 ); but any of 20.11.0 completely breaks, saying that `Failed to transfer Vulkan image to CUDA frame Generic error in an external library` error. Neither version results in SteamVR crashing, but results in a black screen on the headset (SteamVR still streaming and it shows the preview tracking properly).
> 
> Quick edit: It MAY be related because my desktop's running a Nvidia GPU (RTX 2060 with the closed source modules) along with Wayland, so I do have encoder issues just in general because of this setup.

Are y’all sure you have software encoding turned on (and software decoding off) in alvr? And also that you’ve tried [f980f41](https://github.com/jopejoe1/nixpkgs/tree/f980f41dec6830b8153bef3fe052faae6fe00892)?

With those options set, alongside with the launch args mentioned on alvr troubleshooting page, 20.11.0 works fine for me on NVidia (as long as I use f980f41, since the latest commit on this PR makes ALVR segfault for me - a backtrace on lldb with coredumpctl shows it’s trying to call some inexistent symbols on the driver or something?). Pretty sure I’m on 560 Nvidia drivers too, tho I can check.
