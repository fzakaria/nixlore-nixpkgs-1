From: "qaristote" <qaristote@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch --build-host requires sudo
Date: Thu, 28 Nov 2024 23:49:08 +0000
Message-ID: <303190.c2506859768@nixpkgs.nixlore.dev>
In-Reply-To: <303190@nixpkgs.nixlore.dev>
References: <303190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303190#issuecomment-2506859768
X-GitHub-Login: qaristote
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so in fact in NixOS 24.05 the `nixos-rebuild` is slightly different and there is another place where `useSudo` is set:

https://github.com/NixOS/nixpkgs/blob/0c5b4ecbed5b155b705336aa96d878e55acd8685/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L163-L165

So as soon as there are users in the `wheel` group (this is what it looks like the `SUDO_USER` variable is supposed to be) this `sudo` will be inserted, causing the bug. An even simpler fix would thus be to run 
```
SUDO_USER="" nixos-rebuild --build-host ...
```

But the lines at fault have been removed in `nixpkgs-unstable`: the issue has been fixed in #331741, I assume it can be closed now.
