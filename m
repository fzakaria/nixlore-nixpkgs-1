From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: init at 2025.2
Date: Sun, 29 Dec 2024 12:14:11 +0000
Message-ID: <358202.c2564705707@nixpkgs.nixlore.dev>
In-Reply-To: <358202@nixpkgs.nixlore.dev>
References: <358202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358202#issuecomment-2564705707
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah great work since I'm assuming pinging me means it works already. I'm not familiar enough with packaging to determine if the code fits the style but just skimming the CMakeLists.txt to see what other features we could get I have a few.
> 
> Debug symbols: Slangs seems to enable debug symbols for release builds https://github.com/shader-slang/slang/blob/master/CMakeLists.txt#L192 but I don't see a debug output on this drv. If the cmake compilation makes a binary with a build-id and debug symbols on our end it should be as simple as enabling `separateDebugInfo = true;` CUDA, Optix, Aftermath: These all seem to be nvidia things? I think we'd be fine not enabling these since won't be availible on all systems. vendored unordered_dense: I don't believe this one is packaged yet so we can't unvendor it.
> 
> Debug symbols is the only one I believe could be helpful now but the other 2 may be nice in the future. Even then if there's no build id and no easy way to enable it then I say merge.

Yup it's functional, tested on Darwin and Linux. I didn't know about the package request issue before today as it was opened after I created this PR, but now that it's ready I double checked so I could link to it. I can look into the debug symbols. As for nvidia, I'd leave it out initially and we can look into adding unfree features (which anything depending on CUDA would be) in another PR.
