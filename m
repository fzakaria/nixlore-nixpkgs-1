From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland Plasma 6 not working since rebuilding after NVIDIA driver update and flake update, says Xwayland has crashed
Date: Sat, 23 Nov 2024 23:10:55 +0000
Message-ID: <357152.c2495683227@nixpkgs.nixlore.dev>
In-Reply-To: <357152@nixpkgs.nixlore.dev>
References: <357152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357152#issuecomment-2495683227
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized, I ran `neofetch` and `nix-shell -p nix-info --run "nix-info -m"` from my latest working 24.11 generation, not my broken 25.05 generation. No idea how that slipped, sorry. Edited the issue with the right ones. (edit: I also clarified that the cursor it leaves me with is a mouse cursor, not a terminal one. Just in case)

In other news, I was somehow able to get into Plasma 6, with my browser, Konsole and everyhting. In fact, I'm currently writing this from there, on 25.05. What I did was the following:

1. I logged into Plasma Wayland, by booting into the generation built from the latest commit on my [config repo](https://github.com/JuxGD/nixconfig).
2. I went to tty3, got the corrected nix metadata and logged its output in a file, used `nmtui` to connect to my home Wi-Fi so I could log the correct neofetch output into a file, and then, for whatever reason, tried to run `konsole`. Obviously didn't work, it said something about the platform plugin not being able to be initialized. I didn't really do anything to **try** and fix it. Then I did an Ctrl+Alt+F2 to go into the desktop, see if anything had happened, and here I am.

Maybe something I did magically fixed it, or I just had to wait long enough and it would load

Obviously I can't run X11 applications, because Xwayland isn't running. I still have the problem of not being able to run X11 apps tho. Also, Floorp (my browser) has crashed two times this session while writing this, kinda weird. Don't know why Xwayland would cause that. Could be a coincidence, or the maybe since Xwayland was causing problems, that messed with something else.
