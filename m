From: "Morxemplum" <Morxemplum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mcpelauncher-qt: Cant play multiplayer world and the audio is not working
Date: Sun, 09 Mar 2025 09:56:43 +0000
Message-ID: <380493.c2708770968@nixpkgs.nixlore.dev>
In-Reply-To: <380493@nixpkgs.nixlore.dev>
References: <380493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380493#issuecomment-2708770968
X-GitHub-Login: Morxemplum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, so this issue is ambiguous, because there are multiple ways of connecting to multiplayer.

1. Are you using LAN? Devices on the same network are able to connect to each other through LAN. 
2. Are you using a Minecraft Realm? Minecraft Realms also allow for more private multiplayer sessions.
3. Are you attempting to use the Xbox invite system?

For the third option, _this is not an issue that is specific to the NixOS package and [is an upstream issue](https://github.com/minecraft-linux/mcpelauncher-manifest?tab=readme-ov-file#important-minecraft-version-specific-bugs)_. That is because the maintainer behind the package previously used something called MSA Daemon, which he has deprecated and no longer maintains. Because recent mcpelauncher packages -- including the nixpkg -- do not ship with the MSA daemon, most Xbox services will not work with mcpelauncher. This is an unfortunate downside of mcpelauncher and I would love to see upstream fix this problem.

However, if you having problems with any of the other two options, I'll look into it and see what's up.
