From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dangerzone: init at 0.9.1
Date: Wed, 03 Sep 2025 18:52:56 +0000
Message-ID: <405920.c3250385995@nixpkgs.nixlore.dev>
In-Reply-To: <405920@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920#issuecomment-3250385995
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it is still not working on my end, same issue as before : 
```
[DEBUG] Inferred system color scheme as OSColorMode.DARK
[DEBUG] Setting up Dangerzone updater
[DEBUG] Consulting updater settings before checking for updates
[DEBUG] Checking platform type
[DEBUG] Running on Linux, disabling updates
[DEBUG] Will not check for updates, based on updater settings
[INFO] Assigning ID 'uarvog' to doc '/home/user/downloads/dangerzone-test.pdf'
[DEBUG] Removing all documents
[DEBUG] Marking doc uarvog as 'converting'
[INFO] > /run/current-system/sw/bin/podman run --log-driver none --security-opt no-new-privileges --userns nomap --security-opt seccomp=/nix/store/v7hrdcxglycimfkai0lhhb6wc3w6ysnl-dangerzone-0.9.1/share/dangerzone/seccomp.gvisor.json --cap-drop all --cap-add SYS_CHROOT --security-opt label=type:container_engine_t --network=none -u dangerzone --rm -i --name dangerzone-doc-to-pixels-uarvog dangerzone.rocks/dangerzone:20250707-0.9.1-rc2-0-ge40c85a /usr/bin/python3 -m dangerzone.conversion.doc_to_pixels
[ERROR] [doc uarvog] 0% Could not start a disposable qube for the file conversion. More information should have shown up on the top-right corner of your screen.
[DEBUG] Marking doc uarvog as 'failed'
```

Can you share your podman configuration or maybe even your whole NixOS configuration ? (podman is indeed enabled on my side) @keysmashes 

EDIT : 
It's enabled like this on my side : 
```nix
    podman = {
      enable = true;
      defaultNetwork.settings.dns_enabled = true;
    };
```

EDIT 2 : 
I found the issue : 
```bash
Error: crun: open `/run/user/1000/nix-shell-1270473-0/intermediate-mountpoint-1000.0`: Permission denied: OCI permission denied
```

Running this in a nix-shell (nixpkgs-review shell) is breaking some container function, I believe, how are you testing the package on your side just building it outside I guess a nix-shell env.

Seems podman is somewhat broken on my end somehow, it doesn't work either outside of a nix-shell env, fails in a similar fashion, I can run new containers with it, but some specific option is causing that failure.

I however don't really see any permission issues.
