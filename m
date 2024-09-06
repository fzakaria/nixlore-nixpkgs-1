From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: add required capabilities for wayland
Date: Fri, 06 Sep 2024 13:39:59 +0000
Message-ID: <339594.c2334084166@nixpkgs.nixlore.dev>
In-Reply-To: <339594@nixpkgs.nixlore.dev>
References: <339594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339594#issuecomment-2334084166
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ahh, you're right. I'll update my PR draft accordingly.

Trying to test to confirm (on an Arch host running i3 over VNC, with espanso built from source), espanso runs and seems to try to expand without any additional capabilities. Unfortunately it succeeds at deleting the trigger text but the replacement text doesn't appear; I suspect this is an issue with the clipboard and VNC. It is definitely different than the "crash at launch" that I get on Wayland when trying to run without capabilities.

Also, regarding your PR -- IMO users installing espanso with `package = pkgs.espanso-wayland` should -- with documentation -- be opting into the wrapper by default. If espanso *cannot* work on wayland without these capabilities, and we're not going to provide a service that runs as root by default, I think that choice should be enough for the rest to configure itself to be usable. What are your thoughts on simplifying some of your PR to make the module "just work" based on the user's choice of package?

> That's also why I still think the approach from https://github.com/NixOS/nixpkgs/pull/328890 requires probably lower maintenance of the NixOS module code (major concern for https://github.com/NixOS/nixpkgs/pull/328890) than the approach here.

Did you mean to put the same PR for both of those links? Assuming so -- that's interesting, I still worry that the complexity of that approach would make it far more difficult (for me! though perhaps not for you or hypothetical maintainers) to debug / maintain when something eventually goes wrong. Even if it isn't the ultimate cause of a bug, when a bug arises this code should be considered as part of the machinery that is under examination -- and I don't think I could do that well. I am reasonably comfortable with nix and rust, which is why I thought I could help on the respective teams, but I never learned the C family!

That said, your explanatory comments in the code are wonderful and give me a fighting chance at understanding the approach you've taken.

> Yes, but they're running espanso launcher, not espanso worker. I just wanted to point out that this is another indicator that the launcher does more than simply restarting espanso on failures.

Correct -- and this is part of my point. Both NixOS and Home-Manager modules are currently using `espanso daemon` -- which [is also undocumented](https://espanso.org/docs/command%20lIne/cli_list/) but seems to have been working well so far. The documented / blessed path for Linux is to imperatively run `espanso service register` and then `espanso start` thereafter -- it doesn't mention `launcher` AFAICT. It even does [runtime checks to make sure the systemd file points to the expected binary](https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/cli/service/linux.rs#L133) and expects to find it at [`/usr/local/bin/espanso`](https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/path/linux.rs#L25). For MacOS, the [only documented install processes](https://espanso.org/docs/install/mac/) are downloading the .app to Applications or homebrew, and espanso [installs its own plist](https://github.com/espanso/espanso/blob/dev/espanso/src/res/macos/com.federicoterzi.espanso.plist) to manage the service, which also uses `espanso launcher` (not `espanso start`).

So whichever way we go, just by using nix, I think we're already pretty far off the well documented path.

It seems that @KenMacD [has been using the `espanso worker` approach](https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2332233912) for months with generally satisfactory results while the rest of us wayland suckers languish :)
