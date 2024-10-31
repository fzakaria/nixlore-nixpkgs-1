From: "vavakado" <vavakado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine won't work with Cuda
Date: Thu, 31 Oct 2024 01:17:40 +0000
Message-ID: <305891.c2448808606@nixpkgs.nixlore.dev>
In-Reply-To: <305891@nixpkgs.nixlore.dev>
References: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2448808606
X-GitHub-Login: vavakado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vavakado Hey, I think the issue is not that It cannot find the nvenc, is that it was missing some cuda functionality that allowed it to encode the frame without going through RAM, as I understand. Do you get the `warning` I mentioned in a previous comment?
> 
> `Warning: Attempting to use NVENC without CUDA support. Reverting back to GPU -> RAM -> GPU`
> 
> I don't rule out something weird in my config though: https://github.com/danilevy1212/nixos/blob/4afa71d6acd16ea3e292c9e7e6d26cdfad7450d5/hosts/bootse/default.nix#L150-L158 This was my setup when I noticed the issue, I could stream HDR AV1, encoded by nvenc, but it was much slower than other peoples results online with similar hardware, so it made me dig into the logs and that's when I noticed that warning that made me go into this rabbit hole.

Just went back and checked, and oh yes, I missed this warning when I looked at the output and never noticed any issues with encoding because I only stream to my switch which is 720p.
