From: "cornservant" <cornservant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system instability after `nixos-rebuild switch` on `nixos-unstable`
Date: Sat, 26 Jul 2025 18:18:23 +0000
Message-ID: <308925.c3122197326@nixpkgs.nixlore.dev>
In-Reply-To: <308925@nixpkgs.nixlore.dev>
References: <308925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308925#issuecomment-3122197326
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found another way to trigger this issue on systems where the default dbus implementation is not broker:

1. enable `programs.uwsm`, which causes the dbus implementation to change to broker (for some reason this is fine)
2. disable `programs.uwsm` which switches it back to the default dbus implementation, which causes problems to `switch-to-conf` (I made a screencast in https://github.com/NixOS/nixpkgs/issues/428577 demonstrating this in a VM)
