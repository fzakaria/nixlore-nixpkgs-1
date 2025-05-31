From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: notmuch
Date: Sat, 31 May 2025 13:47:16 +0000
Message-ID: <412498.c2925212917@nixpkgs.nixlore.dev>
In-Reply-To: <412498@nixpkgs.nixlore.dev>
References: <412498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412498#issuecomment-2925212917
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a temporary blip with the notmuch server being offline.

I was able to fetch the sources just fine:

```
❯ nix-build -A notmuch.src --check
checking outputs of '/nix/store/5jj15s57lpri7vgyfv1pzxcrszqrxlyw-notmuch-0.39.tar.xz.drv'...

trying https://notmuchmail.org/releases/notmuch-0.39.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  792k  100  792k    0     0   177k      0  0:00:04  0:00:04 --:--:--  177k
/nix/store/22fdld3xal9lxm4kp66464b6f82qxp7j-notmuch-0.39.tar.xz
```

> Unfortunately this breaks the Python package for reasons I don't quite understand just yet.

This is due to the source root being called differently if fetched via the github fetcher. But not sure we need it, considering the server is up again.

The canonical source for notmuch is their git server, so as long as this doesn't keep happening I'd prefer not to switch it to the github mirror, but fetch from the canonical source.
