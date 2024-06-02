From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dyalog: isolates (parallel forEach and co) appear to be broken
Date: Sun, 02 Jun 2024 11:40:43 +0000
Message-ID: <316439.c2143814357@nixpkgs.nixlore.dev>
In-Reply-To: <316439@nixpkgs.nixlore.dev>
References: <316439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316439#issuecomment-2143814357
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Phew, finally found it! The issue was with the `APLProcess` class, which auto-crashed when created. I redirected its output to a file, and it turns out that because I didn't patch `dyalog.rt` to require `ncurses` it wasn't able to load it, thus erroring out.

This is awesome, thanks for the incredibly fast response/fix time. I suspected it was something like this I initially thought that maybe some of the libraries weren't copied over since the nix expression is a little pickier than just cp *.so $out/lib but upon fixing that nothing change really. Usually knowing when to apply patchelf is quite clear as software will let you know if a library is missing so throwing ldd against it generally gives some pretty good insight.


Though if you'd like sharing this information, would you mind telling me how  you found out? Was it just intuition or did you use some sort of tool to debug it to come to the conclusion that this may be the issue. As i couldn't really get hold of logs making any sense when I tried it. This would be quite interesting to me as I most likely will get to fix more dyalog stuff in the future.
