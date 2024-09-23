From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA proprietary drivers fail on Wayland with the latest Linux kernel in NixOS unstable (24.11)
Date: Mon, 23 Sep 2024 18:31:29 +0000
Message-ID: <343774.c2369061862@nixpkgs.nixlore.dev>
In-Reply-To: <343774@nixpkgs.nixlore.dev>
References: <343774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343774#issuecomment-2369061862
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same issue here, I found workaround trick [here](https://bbs.archlinux.org/viewtopic.php?id=299450).

That specifically appears to be about the `GL_FRAMEBUFFER_INCOMPLETE_MISSING_ATTACHMENT` + 
 `GL_FRAMEBUFFER_INCOMPLETE_ATTACHMENT`  errors.

The OP issue meanwhile looks like the wayland server and the compositor disagreeing about which drm node is the render node.

If the OP still has the issue, I've got some more diagnostics I could use:
1. Anything in the journal related to `OpenGL`, looking at similar issues it looks like `kwin_scene_opengl` prints a lot of information about the driver it is using on errors.
2. While experiencing the issue, use `ctrl+alt+f2` to go to the virtual console, log in and run `nix shell nixpkgs#libdrm^bin -c drmdevice` to get some information about the current drm nodes
2a. at this point you might want to try `sudo systemctl restart graphical.target` to manually restart the GUI and see if it starts working.
