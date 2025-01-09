From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-sid: init at 1.1.0
Date: Thu, 09 Jan 2025 22:01:20 +0000
Message-ID: <372081.c2581325362@nixpkgs.nixlore.dev>
In-Reply-To: <372081@nixpkgs.nixlore.dev>
References: <372081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372081#issuecomment-2581325362
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This builds and runs for me, but the standalone doesn't seem to have midi input, or at least they don't show up in pipewire.

This is actually a bug in JUCE, and is present with many other JUCE plugins in nixpkgs! (surgeXT and odin2 were the ones I tested) 
I've applied a custom patch that should fix this, and I'm wondering if I should go ahead and patch all the other packages to include this patch.

> In ardour the vst3 has no audio out!

Fixed by changing from make to ninja. 

Also: removed redundant LTO and CMake flags, and added libXext to LDFLAGS.
