From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sdl{2-compat,3}: clean up dependencies
Date: Fri, 06 Jun 2025 15:20:29 +0000
Message-ID: <414472.c2949590366@nixpkgs.nixlore.dev>
In-Reply-To: <414472@nixpkgs.nixlore.dev>
References: <414472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414472#issuecomment-2949590366
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, indeed, simple message box now fails, and adding zenity to path makes it work:
![image](https://github.com/user-attachments/assets/414f1dcf-19b9-40c0-ab36-954014ea4154)

the relevant code is in https://github.com/libsdl-org/SDL/blob/7dd5e765df239986f78c9b0016e3f3023d885084/src/video/wayland/SDL_waylandvideo.c#L681-L693 for the wayland driver.

However: 
Because of https://github.com/libsdl-org/SDL/blob/7dd5e765df239986f78c9b0016e3f3023d885084/src/video/wayland/SDL_waylandmessagebox.h#L27, it actually becomes external API, which means the assumption "not needed when we have dbus" is invalid. That is kinda ugly....


About `libdecor`: good point. Would that be `wrapGAppsHook3`-only, or gtk4 too?
And: Do you want to take a look at that, or do you want me to poke when i have time?
