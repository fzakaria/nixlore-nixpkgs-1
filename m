From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sdl{2-compat,3}: clean up dependencies
Date: Fri, 06 Jun 2025 16:10:22 +0000
Message-ID: <414472.c2949761426@nixpkgs.nixlore.dev>
In-Reply-To: <414472@nixpkgs.nixlore.dev>
References: <414472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414472#issuecomment-2949761426
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About libdecor: good point. Would that be wrapGAppsHook3-only, or gtk4 too?

Not sure, I'm not very familiar with these hooks.

> And: Do you want to take a look at that, or do you want me to poke when i have time?

I'll take a stab at it over the weekend.

> I suppose we should then keep zenity default-enabled then...

Well, we have the option to just ignore it and hope the user has it in PATH. Arch doesn't list zenity in sdl3 deps, neither does Debian. It's also not mentioned anywhere in the SDL3 docs as a required dependency, you have to read the code to realize that it's actually required for this functionality. It's a subpar experience for Wayland users but it's an option.

> only SDL_messagebox.h ends up in the include directory, but i have yet to check whether it can use different backends than just zenity.

If I recall correctly it'll call only zenity if the video driver is wayland. The issue with this interface is that it assumes that the OS provides some generic message box that can be used for catastrophic app failures. This is true for Windows, macOS or Android but on Linux this assumption fails. On X11 SDL3 [draws a simple message box itself](https://github.com/libsdl-org/SDL/blob/45eb6310a8500e2e9e2eaa5598a616265896462b/include/SDL3/SDL_messagebox.h#L156-L157), on Wayland it hopes zenity is in PATH and on KMSDRM just does [nothing](https://github.com/libsdl-org/SDL/blob/45eb6310a8500e2e9e2eaa5598a616265896462b/src/video/kmsdrm/SDL_kmsdrmvideo.c#L335). Not really sure if there's a principled fix for this.
