From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Fri, 22 Aug 2025 12:49:14 +0000
Message-ID: <399463.c3214272278@nixpkgs.nixlore.dev>
In-Reply-To: <399463@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#issuecomment-3214272278
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> His package provides support for SMART and docker monitoring [..] Will there also be an easy integration of those be possible?

Plugins should work by overriding the `plugins` argument of the package. This is untested though (as our hosts don't require them yet). I would like to integrate those plugins eventually but likely in another PR.

Something like this should work:

```nix
services.cmk_agent.package = pkgs.checkmk-agent.override {
    plugins = [];
};
```
