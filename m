From: "twoneis" <twoneis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: Init at unstable-2023-10-31
Date: Sun, 19 Nov 2023 10:47:14 +0000
Message-ID: <264517.c1817817060@nixpkgs.nixlore.dev>
In-Reply-To: <264517@nixpkgs.nixlore.dev>
References: <264517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264517#issuecomment-1817817060
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KiaraGrouwstra Could you try adding libglvnd to the buildInputs (and parameters) and these rust flags?
```
RUSTFLAGS = map (a: "-C link-arg=${a}") [
    "-Wl,--push-state,--no-as-needed"
    "-lEGL"
    "-lwayland-client"
    "-Wl,--pop-state"
  ];
```
The rust flags are copied from the cosmic-comp nixpkg, I'm not sure if all of them are really necessary. Please let me know if this fixes the issue for you.
