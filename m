From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sun, 21 Dec 2025 23:47:19 +0000
Message-ID: <369574.c3679741728@nixpkgs.nixlore.dev>
In-Reply-To: <369574@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#issuecomment-3679741728
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matkijahenkilo As mention in the notification when you first launch gsr ui, it cant work properly on wayland because of wayland limitations (specifically with how it interacts with xwayland applications (games), since they get minimized when you open a fullscreen application when the game is fullscreen). It will never be possible to make it work properly on wayland and it instead has to rely on multiple hacks and undefined behavior in different wayland compositors + xwayland to hopefully work, in every scenario.

The fix for your issue would be to add yet another hack that hopefully works. Report the issue you have by email as mentioned here: https://git.dec05eba.com/?p=about and explain exactly how to reproduce it, for example which terminal that is that you have focused. I think in your case the issue is that you have an x11 application in the background (the browser) that is fullscreen while the terminal is a wayland application. If you try to make the browser a window instead of fullscreen and then open the gsr ui again then I dont think you would have that issue of typing text in terminal and gsr ui at the same time.
