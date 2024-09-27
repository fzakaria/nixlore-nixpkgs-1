From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate requires ffmpeg-full
Date: Fri, 27 Sep 2024 20:25:07 +0000
Message-ID: <344114.c2379999645@nixpkgs.nixlore.dev>
In-Reply-To: <344114@nixpkgs.nixlore.dev>
References: <344114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344114#issuecomment-2379999645
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there is a good reason to not use `ffmpeg-full` by default, maybe there could be a module option, where users can choose their ffmpeg package?

ffmpeg-full should not be used by default due to its closure size. It's something users should opt in to use if they need niche or advanced features that you wouldn't typically need from ffmpeg.

Adding an option to the module would be the best course of action if needing to customise ffmpeg is a common requirement here. (Please note that I don't know this module, I only maintain ffmpeg.)

Which feature flag provides this functionality you need? `withCuda` perhaps? Please try `ffmpeg-headless.override { withCuda = true; }` rather than ffmpeg-full to find out.

We could also look into enabling that feature in regular ffmpeg if you can make a case for it. What we would need to know is whether this is something you'd expect a "normal" ffmpeg package to have and whether it technologically feasible to enable (i.e. no unfree deps and no dramatic closure size).

cc @jopejoe1 @emilazy
