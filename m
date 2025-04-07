From: "higherorderfunctor" <higherorderfunctor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlykey: fails to launch on x86_64 linux
Date: Mon, 07 Apr 2025 06:29:39 +0000
Message-ID: <386751.c2782160072@nixpkgs.nixlore.dev>
In-Reply-To: <386751@nixpkgs.nixlore.dev>
References: <386751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386751#issuecomment-2782160072
X-GitHub-Login: higherorderfunctor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
NW_PRE_ARGS="--ozone-platform=x11 --disable-gpu --force-cpu-draw --enable-logging=stderr" onlykey
```

This error is an upstream bug where they don't check for undefined.  That said, when manually patching upstream, the message goes away, but it doesn't fix the issue.

```
[65529:65529:0407/001014.585975:INFO:CONSOLE(1913)] "Error handling response: TypeError: Cannot read properties of undefined (reading 'forEach')
    at chrome-extension://nfpndpbhghilimkkddenamghncggadmg/scripts/onlyKey/OnlyKeyWizard.js:4:15", source: chrome-extension://nfpndpbhghilimkkddenamghncggadmg/app.html (1913)
```

I am guessing this is the actual fault.

```
[65529:65529:0407/001014.586044:INFO:CONSOLE(1913)] "Unchecked runtime.lastError: Operation failed because PasswordsPrivateDelegate wasn't created.", source: chrome-extension://nfpndpbhghilimkkddenamghncggadmg/app.html
```

Doing a little research, it may be related to some interaction with gnome keyring?

I have a franken-gnome setup using [astal](https://github.com/Aylur/astal) and Hyprland/Hyprlock where I only install bits and pieces of gnome instead of the whole suite.  I do have keyring installed and I don't see any errors related to it in journalctl, but I've had some issues in the past with it, so maybe that could be related...

Not sure what everyone else has for a setup.
