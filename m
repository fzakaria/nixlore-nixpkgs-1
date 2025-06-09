From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers.containers: podman rootless not working
Date: Mon, 09 Jun 2025 09:32:31 +0000
Message-ID: <389088.c2955231279@nixpkgs.nixlore.dev>
In-Reply-To: <389088@nixpkgs.nixlore.dev>
References: <389088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389088#issuecomment-2955231279
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back to the original report: @rustikus I managed to get your reproducer to work (as in, I container is running and I could connect to Redis via `redis-cli`) by removing the `linger = true;`.

The important thing to remember is that you __need__ `linger=true;` for containers with healthchecks and it must __not__ be set for containers with sdnotify=conmon. I could've sworn that there was a warning for this that might've caught this, will recheck later.

Yes, this means it's currently only possible to use conmon __xor__ healthy as sdnotify strategy per user and even though I dug quite deep into what podman is doing for unprivileged containers, I don't understand why that's the case I'm afraid.

EDIT: OK, there's actually a warning printed out:

```
trace: evaluation warning: Podman container redis is configured as rootless (user redis)
with `--sdnotify=conmon`, but lingering for this user is turned on.
```

I just missed it because I re-evaluated the VM with my fix applied (i.e. lingering off) 🙃 

Anyways, fix should be clear now. Unless somebody finds out why lignering must be _off_ for conmon, there's not much else I can do I'm afraid.
