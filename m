From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cross-seed: init module
Date: Sat, 22 Feb 2025 13:04:42 +0000
Message-ID: <383409.rc1966512464@nixpkgs.nixlore.dev>
In-Reply-To: <383409.patch.3b3bced9c5da@nixpkgs.nixlore.dev>
References: <383409@nixpkgs.nixlore.dev> <383409.patch.3b3bced9c5da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383409#discussion_r1966512464
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cross-seed.nix b/nixos/tests/cross-seed.nix

This test doesn't pass.

```
machine # [   10.419320] systemd[1]: Starting cross-seed...
machine # [   10.437608] (re-start)[974]: cross-seed.service: Failed to set up mount namespacing: /var/lib/cross-seed/output: No such file or directory
machine # [   10.438795] (re-start)[974]: cross-seed.service: Failed at step NAMESPACE spawning /nix/store/j251ng8xbw97sglf6nlxf778lsr1jvi5-unit-script-cross-seed-pre-start/bin/cross-seed-pre-start: No such file or directory
machine # [   10.441525] systemd[1]: cross-seed.service: Control process exited, code=exited, status=226/NAMESPACE
machine # [   10.443213] systemd[1]: cross-seed.service: Failed with result 'exit-code'.
machine # [   10.444410] systemd[1]: Failed to start cross-seed.
```

Probably we should just delete the test for now then we can add it back in when it works?
