From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mangohud: libGL issue with minetest
Date: Thu, 10 Oct 2024 19:49:05 +0000
Message-ID: <347777.c2405911987@nixpkgs.nixlore.dev>
In-Reply-To: <347777@nixpkgs.nixlore.dev>
References: <347777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347777#issuecomment-2405911987
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh this is going to be tricky to figure out. I explicitly avoided hard-coding the libGL dependency in mangohud because games should already have libGL or vulkan loaded to render the game... I don't think it's a good idea to force the wrapped game to use a version that could be incompatible.

But from what I'm seeing with minetest, it looks like it uses `libGL` indirectly through IrrlichtMt, and won't have it loaded at the time mangohud hooks into the game.

It seems like mangohud does work if I hardcode libGL, but the font rasterization seems a bit off, and I want to make sure that adding it won't break other games:

![image](https://github.com/user-attachments/assets/15fa59e1-96e6-4a5a-b120-02b8b0892d46)
