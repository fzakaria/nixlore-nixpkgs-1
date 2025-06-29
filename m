From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Sun, 29 Jun 2025 03:32:16 +0000
Message-ID: <420797.c3016265543@nixpkgs.nixlore.dev>
In-Reply-To: <420797@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#issuecomment-3016265543
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking for this on function entry:
```
000000000040aa00 <_ZL28find_plugindir_spec_functioniPPKc>:
  40aa00:       55                      push   %rbp
  40aa01:       48 89 e5                mov    %rsp,%rbp  # <- good
```
I found those on x86_64 gcc. If you try e.g. x86_64 cargo, I think you will also get these. They don't have to be exactly the first two instructions.

It's also normal for some functions to not have this. For example, a lot of `.cold` functions don't have this, which makes sense because they're not really functions in their own rights, but chunks of other functions moved out of the way.

However, in the rustc disassembly provided, a large amount of functions don't seem to have this pattern, for some reason. It seems that only functions from libstd were given frame pointers, whereas rustc's own functions are not.
