From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't depend on ffmpeg-full
Date: Sun, 10 Nov 2024 07:58:45 +0000
Message-ID: <271863.c2466629481@nixpkgs.nixlore.dev>
In-Reply-To: <271863@nixpkgs.nixlore.dev>
References: <271863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271863#issuecomment-2466629481
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so life got in the way but with a year of delay, I think we can finally do this.

Our ffmpeg now has AV1 encoders, webp support, the `ffplay` binary and [will have OpenCL support soon](https://github.com/NixOS/nixpkgs/pull/354937).

If you need any feature from ffmpeg-full that our current non-full ffmpegs currently do not offer, please speak up!  
Our only constraint is closure size here which is always weighed against usefulness and may not even increase by much.

I'm planning to remove all usages of ffmpeg-full from Nixpkgs after the 24.11 release. I'll perhaps also look into making ffmpeg-full an alias such that it will throw an eval error when used within Nixpkgs to prevent future usages.

If you absolutely must have ffmpeg-full for some reason, please speak up about that reason so that we can fix it or find a workaround.
