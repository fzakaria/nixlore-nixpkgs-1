From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Tue, 16 Dec 2025 11:10:41 +0000
Message-ID: <371556.c3660003496@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-3660003496
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue would be the daemon does not follow the working directory and always wanna write to exec location:

```
2025-12-16T02:11:53-08:00 INFO: Working directory: /root

2025-12-16T02:11:53-08:00 INFO: server: https://sp-dir.uwn.com
2025-12-16T02:11:53-08:00 DEBUG: run from directory: /nix/store/2dszmqfyvzgjqv8rh96d9kgnvdj8991i-wifiman-1.2.8/lib/wifiman-desktop
2025-12-16T02:11:53-08:00 DEBUG: service configuration: /nix/store/2dszmqfyvzgjqv8rh96d9kgnvdj8991i-wifiman-1.2.8/lib/wifiman-desktop/service.json
2025-12-16T02:11:53-08:00 DEBUG: wg-quick: /nix/store/2dszmqfyvzgjqv8rh96d9kgnvdj8991i-wifiman-1.2.8/lib/wifiman-desktop/wg-quick
2025-12-16T02:11:53-08:00 DEBUG: teleport configuration: /nix/store/2dszmqfyvzgjqv8rh96d9kgnvdj8991i-wifiman-1.2.8/lib/wifiman-desktop/utun.conf
2025-12-16T02:11:53-08:00 DEBUG: wireguard configuration command: /nix/store/2dszmqfyvzgjqv8rh96d9kgnvdj8991i-wifiman-1.2.8/lib/wifiman-desktop/wg
```

I don't know how to shadow directory here because there are also other executable needed for this application.
