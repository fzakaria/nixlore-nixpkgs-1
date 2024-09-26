From: "1e-1xer" <1e-1xer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: add ozone platform hint for wayland
Date: Thu, 26 Sep 2024 21:12:16 +0000
Message-ID: <335608.c2377947391@nixpkgs.nixlore.dev>
In-Reply-To: <335608@nixpkgs.nixlore.dev>
References: <335608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335608#issuecomment-2377947391
X-GitHub-Login: 1e-1xer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just so you know, this broke wire for me while running X. it was giving me the error:

`[###/###:ERROR:wayland_connection.cc(196)] Failed to connect to Wayland display: No such file or directory (2)
[###/###:ERROR:ozone_platform_wayland.cc(264)] Failed to initialize Wayland platform
[###/###:ERROR:env.cc(257)] The platform failed to initialize.  Exiting.`

not sure if that's just an issue with my specific setup or whatever. i fixed it for now by changing `wire-desktop` in my packages to
`(wire-desktop.overrideAttrs (oldAttrs: {
    preFixup = '''';
    })
 )`

i'm sure an if statement before the `preFixup` declaration to check if the user is on wayland would handle it, however that's done in nix. i'm not good at neither nix nor github or i'd submit a pr myself, sorry
