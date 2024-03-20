From: "tjkirch" <tjkirch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6: First application launched from task manager after rebuild crashes
Date: Wed, 20 Mar 2024 05:36:31 +0000
Message-ID: <296051.c2008688884@nixpkgs.nixlore.dev>
In-Reply-To: <296051@nixpkgs.nixlore.dev>
References: <296051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296051#issuecomment-2008688884
X-GitHub-Login: tjkirch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having an issue very similar to this, so I thought I would comment in case the differences are important.  I'm also a very new NixOS user, so I apologize if I'm not using the right terms!  For reference, I switched to Plasma 6 immediately after installing NixOS, so I don't have much / any Plasma 5 cruft.  I don't use flakes.

Here's what I see: when I do a nixos-rebuild and activate, even if it's just adding packages and not changing anything existing, I see the same issue with Plasma not being able to run an application from a launcher icon in the task manager - for me, this is Firefox, which is my `preferred://browser`.  (It's not related to the first thing I click; it's always Firefox, the first launcher icon in my tray.)  The icon becomes a blank page, as in the screenshot above, and I get a similar message about Plasma Workspace not being able to read `preferred://browser`.  (I can launch Firefox in other ways.)  Sometimes another launcher icon in the tray will also become a blank page and not work, but never all of the launcher icons.  In addition, I can't launch certain other applications from the main application launcher menu (not the tray), including System Settings - when I click it, nothing at all happens.  I can run most other applications from the launcher menu, though.

I just tried `plasmashell --replace & disown` and it did fix the broken icons in the launcher menu and tray, and the applications launch fine, but doing this kills some programs so I'd like to avoid it.  The problem is also fixed if I reboot, which is the opposite of what was mentioned above.

```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05pre598982.b06025f1533a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
