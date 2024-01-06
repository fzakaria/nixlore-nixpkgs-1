From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torch cannot initialize CUDA
Date: Sat, 06 Jan 2024 14:54:43 +0000
Message-ID: <278976.c1879720077@nixpkgs.nixlore.dev>
In-Reply-To: <278976@nixpkgs.nixlore.dev>
References: <278976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278976#issuecomment-1879720077
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my experience sometimes stuff like that happens because the program can't find libcuda.so.1 and friends.

This path is already part of `DT_RUNPATH` and shouldn't be an issue, unless the user has set a conflicting `LD_LIBRARY_PATH`. In this case the driver was located successfully, e.g. we see the destructors called after the error message: https://gist.github.com/natsukium/889a4734db67ba1ada84793af33c8358#file-ld-debug-failed-log-L640-L644

What is more likely is the cudart/libcuda/kernel module version mismatch (e.g. https://github.com/NixOS/nixpkgs/issues/255070). The libcuda/kernel module mismatch would've been addressed by a reboot. The cudart/libcuda mismatch - by using a newer driver or an older cudart, I guess.

@natsukium did you have to reboot before it all started working again?
