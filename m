From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Tries to stop transient mount units
Date: Mon, 23 Sep 2024 19:53:53 +0000
Message-ID: <343975.c2369240720@nixpkgs.nixlore.dev>
In-Reply-To: <343975@nixpkgs.nixlore.dev>
References: <343975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343975#issuecomment-2369240720
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the next question is... why is this only happening in this particular test? Isn't this mount unit always transient like this on NixOS, because of the ro bind mount?

EDIT: well, it's the same anyway. Here it is on my machine:

```
$ systemctl show -p Transient -p IgnoreOnIsolate nix-store.mount 
IgnoreOnIsolate=yes
Transient=no
```

and here it is in the test:

```
machine: must succeed: systemctl show -p Transient -p IgnoreOnIsolate nix-store.mount
(finished: must succeed: systemctl show -p Transient -p IgnoreOnIsolate nix-store.mount, in 0.02 seconds)
IgnoreOnIsolate=yes
Transient=no
```
