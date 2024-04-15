From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Mon, 15 Apr 2024 14:55:31 +0000
Message-ID: <270372.c2057061114@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2057061114
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The nxm links are currently registered [in  `~/.local/share/applications/nexusmods-app-nxm.desktop` which uses an executable in `lib/nexus-mods-app`]                    
> 
> That is an issue [because dotnet is not available]
> 
> But it does work if I change to the executable in `bin` directory.

The app itself [creates the desktop entry at runtime](https://github.com/Nexus-Mods/NexusMods.App/blob/51fb1bd09e722dfcd804767cab35addbf3f83f92/src/NexusMods.CrossPlatform/ProtocolRegistration/ProtocolRegistrationLinux.cs#L44-L70). I guess the app is using `argv[0]`'s absolute path, which is the wrapped exe not the wrapper?

One approach would be to disable the app generating the desktop entry and write it ourselves at build time.

Alternatively, if runtime creation is preferred (to support an in-app "handle nxm links" toggle), we could patch the relevant code to use a hard-coded path.

Or is there a way we can get the wrapped process to inherit the wrapper's `argv[0]`?

How is this handles for (e.g.) Steam's autostart desktop entry and other apps that like to create entries dynamically?
