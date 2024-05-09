From: "jmpunkt" <jmpunkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aw-watcher-window-wayland: fix version of rustc-serialize
Date: Thu, 09 May 2024 12:02:36 +0000
Message-ID: <310125.c2102531349@nixpkgs.nixlore.dev>
In-Reply-To: <310125@nixpkgs.nixlore.dev>
References: <310125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310125#issuecomment-2102531349
X-GitHub-Login: jmpunkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the package with Phosh, the only other platform which is supported. I started the 'aw-server-rust'. Under Phosh, '
aw-watcher-window-wayland' runs without a panic. I am guessing it is working properly, but I am neither using Phosh nor aw-watcher to fully verify their correct behavior.


Tested with the configuration
```nix
services.xserver.desktopManager.phosh = {
  enable = true;
  user = "jonas";
  group = "users";
};
services.xserver = {
  enable = true;
};
```

In order to run, disable all other desktop/window and login managers. Phosh will boot itself right away. The passcode is your user password, use your keyboard for that. I could only run Emacs for some reason, but that was enough to start this package without an exception.
