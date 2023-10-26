From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cardboard updates
Date: Thu, 26 Oct 2023 00:29:42 +0000
Message-ID: <262428.c1780237079@nixpkgs.nixlore.dev>
In-Reply-To: <262428@nixpkgs.nixlore.dev>
References: <262428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262428#issuecomment-1780237079
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi there,
apologies for my late response.
would you perhaps have any pointers on how to use this?
i perhaps somewhat naively tried:
```
  programs.cardboard.enable = true;
```
however, this yielded me an [error](https://github.com/NixOS/nixpkgs/blob/c8c3423a38e672dd2fd63e9ccfb372639a63ca27/nixos/modules/services/x11/display-managers/default.nix#L233-L238):
```
error: Package, 'cardboard-unstable-2021-05-10', did not specify any session names, as strings, in
'passthru.providedSessions'. This is required when used as a session package.
The session names can be looked up in:
/nix/store/d7b2rvnrkmf0dqcdkbfhlnm27i47mhdk-cardboard-unstable-2021-05-10/share/xsessions
/nix/store/d7b2rvnrkmf0dqcdkbfhlnm27i47mhdk-cardboard-unstable-2021-05-10/share/wayland-sessions
$ ls /nix/store/d7b2rvnrkmf0dqcdkbfhlnm27i47mhdk-cardboard-unstable-2021-05-10/share/wayland-sessions
cardboard.desktop
```
it appears it is expecting something like:
```
<package>.providedSessions = [ "cardboard.desktop" ]
```
