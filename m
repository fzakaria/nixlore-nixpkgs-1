From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] globalprotect-openconnect: add core logic and packages for 2.x releases
Date: Sun, 07 Jul 2024 21:52:01 +0000
Message-ID: <316526.c2212587624@nixpkgs.nixlore.dev>
In-Reply-To: <316526@nixpkgs.nixlore.dev>
References: <316526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316526#issuecomment-2212587624
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I tried `sudo -E gpclient connect --default-browser https://<server> --csd-wrapper /nix/store/23fp3lf2fw6qsajw6bgig0mpi74xzl1v-openconnect-9.12/libexec/openconnect/hipreport.sh` and I can report three hiccups:

1. the first in-browser login seems to always fail, and immediately launches a second one, which succeeds.
2. the tunnel doesn't work until:
```
[2024-07-07T21:47:19Z WARN  openconnect::ffi] ESP detected dead peer
[2024-07-07T21:47:19Z WARN  openconnect::ffi] Failed to connect ESP tunnel; using HTTPS instead.
```
3. As you can see in my command line, I had to dig the hipreport.sh path out of the old v1 systemd service file and paste that into the command manually

I will try using it this week at work, but ergonomically it seems like a step back for me at first blush.
