From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 23:57:32 +0000
Message-ID: <318647.c2181745061@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2181745061
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I can't find any .desktop files in `result`, even if I add 

> How's this? I tried applying all the changes from the discussion above.

Diff looks good. How's it run on your end?

I still have two issues outstanding:

#### Desktop files don't seem to be installed

I don't mean the nxm mimetype association done at runtime, rather the ones templated at build time.

I assume I should be able to find these in `result/share` after running `nix build .#nexusmods-app`?

I think we need to do something in the install phase to copy "data" files over to `xdg_data_home`? How do other packages handle their desktop files, man pages, etc? I was under the impression `copyDesktopItems` was supposed to handle this for us.

I think this was already an issue with the 0.4.1 package.

#### I can't figure out how to launch the UI

`nix run .#nexusmods-app -- --help` works fine, and some other commands like `nix run .#nexusmods-app -- associate-nxm`.

However `nix run .#nexusmods-app` and `nix run .#nexusmods-app -- as-main-ui` both do nothing.

I suspect I am missing something or hitting an upstream bug?
