From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-relay: 1.27.9 -> 1.27.10
Date: Sun, 08 Sep 2024 12:55:05 +0000
Message-ID: <334572.c2336676260@nixpkgs.nixlore.dev>
In-Reply-To: <334572@nixpkgs.nixlore.dev>
References: <334572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334572#issuecomment-2336676260
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks building `syncthing`:

```
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
substitute(): ERROR: file 'etc/linux-systemd/system/syncthing-resume.service' does not exist
```

It seems that service unit was removed (https://github.com/syncthing/syncthing/pull/9611) in 1.27.10.

cc @smancill
