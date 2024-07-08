From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Mon, 08 Jul 2024 22:15:15 +0000
Message-ID: <309025.c2215442447@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2215442447
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realised, we could alternatively add in `macos-builder.nix` something like
```nix
services.openssh.authorizedKeysInHomedir = lib.mkDefault false;
```

... but that seems both like bad UX (defining a subtly-different default behaviour in a second place, that's not shown in the documentation or search.nixos.org) and fails to address the actual issue: we *need* modules to depend on `stateVersion` sometimes, and there's not even a documented reason why this profile should fail to eval if it depends on `stateVersion`.
