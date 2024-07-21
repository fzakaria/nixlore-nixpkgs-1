From: "AlexLJordan" <AlexLJordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify failed to start
Date: Sun, 21 Jul 2024 15:42:34 +0000
Message-ID: <316216.c2241691368@nixpkgs.nixlore.dev>
In-Reply-To: <316216@nixpkgs.nixlore.dev>
References: <316216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316216#issuecomment-2241691368
X-GitHub-Login: AlexLJordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SOLUTION (for my case):

Since I had really dumb issues with discord waiting for kwallet (even tho i'm using KeepassXC as my Secret Service) and kwallet is disabled, i tried the following invocation (which fixed discord):

```
spotify --password-store=gnome-libsecret
```

both of them are electron apps, which apparently both sh*t the bed when KDE doesn't have kwallet running. 
Discord was recoverable, just took a million years to start up. 
Spotify apparently just waits forever, unable to load its GUI.

Hope this helps anyone in the future.
I'm now gonna add that parameter in my spotify.desktop file and scream into the void.

---
i had it set to `basic` before which stores passwords in plaintext. I just now found these docs:
https://chromium.googlesource.com/chromium/src/+/HEAD/docs/linux/password_storage.md

And then looked up what "gnome-libsecret" actually does, and tada, it talks to keepassxc's implementation of Secret Service.
And Chrome/Electron is apparently unable to figure this out on its on. Welcome to 2024.

---

Just found out, that after logging in again, **it doesn't even use the keyring.** But it refuses to start without one.
