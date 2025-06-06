From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sdl{2-compat,3}: clean up dependencies
Date: Fri, 06 Jun 2025 15:32:04 +0000
Message-ID: <414472.c2949625906@nixpkgs.nixlore.dev>
In-Reply-To: <414472@nixpkgs.nixlore.dev>
References: <414472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414472#issuecomment-2949625906
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we should then keep zenity default-enabled then... But then the actual question is, does `sdl2-compat` message box call the sdl3 zenity-backed message box?

`SDL2_classic` did have the zenity logic: https://github.com/libsdl-org/SDL/blob/341629636681f88fac444b92a3d2cbf8e88cf065/src/video/wayland/SDL_waylandmessagebox.c#L55
But, we never enabled that in nixpkgs, and apparently nothing broke. So i am a little confused about what is going on.

Is this just bad maintenance of SDL before we picked it up, or is this actually not needed?
