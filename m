From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: Can't declare devices in nixos config unless overrideDevice is false
Date: Mon, 17 Mar 2025 20:34:56 +0000
Message-ID: <326704.c2730819822@nixpkgs.nixlore.dev>
In-Reply-To: <326704@nixpkgs.nixlore.dev>
References: <326704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326704#issuecomment-2730819822
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nvmd. I think I need to use `env RUNTIME_DIRECTORY=/home/dpc/.syncthing-data/.config/syncthing bash -x /nix/store/xv1c234wdgliizk3pmxlfczzzbcqy8wh-merge-syncthing-config`


After that I was able to debug more, by making myself a copy of that script, and hacking it to print more info, and I discovered it was ... an user error(?), and I had somehow `0` an `O` changed in the id, and somehow it was succesfully adding, then deleting the host as stale. 

I find it unlikely that I didn't just copy&paste that id, so I wonder if something about serialization of 0 and O didn't change upstream... Typically good encodings would avoid characters like that.

As far as I can tell 

```
overrideDevice=true
overrideFolder=true
```

works OK and the issue can be closed, so after making all that noise, I'll close it. Reopen if I missed something, or your think the issue is still there?
