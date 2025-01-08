From: "xinyifly" <xinyifly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.sway.enable` and `programs.niri.enable` conflict
Date: Wed, 08 Jan 2025 07:11:04 +0000
Message-ID: <372034.c2576901071@nixpkgs.nixlore.dev>
In-Reply-To: <372034@nixpkgs.nixlore.dev>
References: <372034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372034#issuecomment-2576901071
X-GitHub-Login: xinyifly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's exactly same reason which prevents me trying niri out.

I don't know if there is a reason niri need to set this `wlr.enable` attribute to false explicitly.

Or maybe simply because the current `wayland-session.nix` infrastructure doesn't support adding a wm which doesn't care wlr enable or not.

A improve idea is get `wayland-session.nix` enableWlrPortal defaults to null:

```
{
  enableWlrPortal ? null,
  // ...
}
```

```
{
  xdg.portal.wlr.enable = lib.mkIf (enableWlrPortal != null) enableWlrPortal;
}
```
