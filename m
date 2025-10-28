From: "arexon" <arexon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mcpelauncher-qt: Cant play multiplayer world and the audio is not working
Date: Tue, 28 Oct 2025 14:20:05 +0000
Message-ID: <380493.c3456745728@nixpkgs.nixlore.dev>
In-Reply-To: <380493@nixpkgs.nixlore.dev>
References: <380493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380493#issuecomment-3456745728
X-GitHub-Login: arexon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that it's running under xwayland when building the client with the given cmake flags. Running `xwininfo` gives the following:
```
xwininfo: Window id: 0x2e00034 "Minecraft"
```

Interestingly though, removing `(lib.cmakeFeature "GAMEWINDOW_SYSTEM" "SDL3")` but keeping `(lib.cmakeBool "SDL3_VENDORED" false)` still fixes the audio issue while not making the window run under xwayland. `xwininfo` doesn't seem to detect it from my testing.
