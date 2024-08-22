From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot_4: fails to run in non-NixOS system likely due to missing OpenGL runtime dependency
Date: Thu, 22 Aug 2024 11:26:57 +0000
Message-ID: <336400.c2304432631@nixpkgs.nixlore.dev>
In-Reply-To: <336400@nixpkgs.nixlore.dev>
References: <336400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336400#issuecomment-2304432631
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you running it from a non-NixOS distro? Then you might need https://github.com/nix-community/nixGL

This does indeed work, thank you for the info!

Just to make sure I understand the problem: The issue is, that nixpkgs cannot `patchelf` in the "correct" version of mesa, etc, because I can't guarantee which graphics driver will actually be used to run the application, so nixOS just adds the current running driver's mesa library to `LD_LIBRARY_PATH` which can then be found by applications. Since I'm not running nixOS on this machine, nothing performs this step, hence Godot falls over?

Is there a way to teach home manager to add the correct LD_LIBRARY_PATH values to all of my shells? I'm looking for a way to avoid running the `nixGLIntel` wrapper because I need to give the Godot executable name to emacs (for language server reasons) and I don't think that will play well with a wrapper :sweat_smile: 

Thanks in any case, I learned something new today :)
