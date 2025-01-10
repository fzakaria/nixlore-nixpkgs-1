From: "CrazyWolf13" <CrazyWolf13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modrinth doesn't launch on unstable channel
Date: Fri, 10 Jan 2025 21:11:55 +0000
Message-ID: <359820.c2584216293@nixpkgs.nixlore.dev>
In-Reply-To: <359820@nixpkgs.nixlore.dev>
References: <359820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359820#issuecomment-2584216293
X-GitHub-Login: CrazyWolf13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi 
I can confirm this behaviour, I get this error:

```
2025-01-10T21:56:15.449730028+01:00  INFO theseus_gui: Initialized tracing subscriber. Loading Modrinth App!
2025-01-10T21:56:15.453688323+01:00  INFO theseus_gui: Initializing app...
```
Issue happens since I switched from default nixos to the proprietary nvidia drivers.

I've set:
```
	environment.sessionVariables = {
		"WEBKIT_DISABLE_DMABUF_RENDERER" = "1";
		"WEBKIT_DISABLE_COMPOSITING_MODE" = "1";
	};
```
And I'm also on wayland, though this did not fix anything, anything else I coud try?

The other things mentioned in the linked tauri issues either don't seem to apply to me or also don't fix the issue.


EDIT: 
I finally found a fix on an older reddit thread:

adding GDK_BACKEND=x11 makes it work again.
(NixOS Wayland Gnome)
