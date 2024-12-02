From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Mon, 02 Dec 2024 07:24:20 +0000
Message-ID: <350069.c2510761359@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2510761359
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think somehow the config file also isn't being made read only or something, which is very frustrating cause it gets over written

If you are talking about this PR for 0.21.1, then I should probably mention that you can't configure the server service through the dashboard. The configuration you put into the `services.wivrn.json` field is serialized into json and passed as a file flag to the server so whatever changes you might make when it's running won't persist through restarts. The dashboard itself is mostly useless when using the service

>  I still cannot solve why the server doesn't let me connect without restarting it from the GUI

Could you elaborate more on this issue? It sounds rather interesting. Maybe some logs when attempting to connect?

As far as the `CUDA_TOOLKIT_ROOT_DIR` issue goes, I can't actually tell if it's related to this package or not. I was actually able to recreate this, but it seems to only pop up when you are importing the package with a `callPackage`.

The whole point of the module is to control as much of the environment as possible to keep the server as stable as possible but there's still some weird issues to figure out :sweat_smile:
