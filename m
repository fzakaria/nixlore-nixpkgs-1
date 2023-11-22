From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium/Electron applications can no longer find libGL/etc.
Date: Wed, 22 Nov 2023 03:39:06 +0000
Message-ID: <269104.c1822039056@nixpkgs.nixlore.dev>
In-Reply-To: <269104@nixpkgs.nixlore.dev>
References: <269104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269104#issuecomment-1822039056
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like it might also be affecting all Chromium based software, including, well, Chromium. I'm trying right now to see if the same commit seems to be the issue, but understandably it takes a rather long time to build Chromium to test, so I might not have the answer right away. If so though, I guess I need to update this issue.

What I don't understand is that Chromium appears to include both libGL and vulkan-loader in the library path. Looks like it's actually libEGL that's missing, specifically not libGL. Is libGL in buildInputs (as was done in Cairo until the change that seems to break things) doing something extra magical that putting libGL in library path does not?

edit: Chromium logs specifically complain about not being able to find libGL, so this was probably a red herring.
