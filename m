From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtile: package option ignored
Date: Sat, 08 Mar 2025 21:35:47 +0000
Message-ID: <380376.r2669267968@nixpkgs.nixlore.dev>
In-Reply-To: <380376@nixpkgs.nixlore.dev>
References: <380376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380376#pullrequestreview-2669267968
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR currently breaks the build when no explicit `package` value is defined:

```
       … while evaluating definitions from `/nix/store/sf2j6ca3gs7q112d5bw5vb89i51x62k6-nixpkgs-patched/nixos/modules/services/x11/window-managers/qtile.nix':

       … while evaluating the option `services.xserver.windowManager.qtile.finalPackage':

       … while evaluating definitions from `/nix/store/sf2j6ca3gs7q112d5bw5vb89i51x62k6-nixpkgs-patched/nixos/modules/services/x11/window-managers/qtile.nix':

       … while evaluating the option `services.xserver.windowManager.qtile.package':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: qtile cannot be found in pkgs
```

I'm pretty certain this is caused by the change of the default `package` from `qtile-unwrapped` to `qtile`, which doesn't exist (it's in `python3.pkgs` after all).
