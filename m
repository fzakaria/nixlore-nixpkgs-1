From: "paholg" <paholg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Vanta Agent
Date: Mon, 28 Apr 2025 15:46:21 +0000
Message-ID: <327619.c2835694594@nixpkgs.nixlore.dev>
In-Reply-To: <327619@nixpkgs.nixlore.dev>
References: <327619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327619#issuecomment-2835694594
X-GitHub-Login: paholg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tscolari I didn't do anything special, just followed the distrobox instructions to setup a container with systemd and root, and installing and running vanta there hasn't been an issue.

It looks like you might be missing root.

Fwiw, here's my command to create it: 

```
distrobox create -i debian:stable \
        -n vanta \
        -r \
        --home "$HOME/vanta/" \
        --init \
        --additional-packages "systemd libpam-systemd pipewire-audio-client-libraries"
```

And to enter:

```
distrobox enter --root -nw vanta
```

I suspect you're missing root on one or both of these commands.
