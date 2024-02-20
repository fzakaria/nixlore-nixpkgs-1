From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: warn on ambiguous password settings
Date: Tue, 20 Feb 2024 11:07:13 +0000
Message-ID: <287506.c1953978284@nixpkgs.nixlore.dev>
In-Reply-To: <287506@nixpkgs.nixlore.dev>
References: <287506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287506#issuecomment-1953978284
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 i'm fairly certain /etc/shadow & /etc/passwd are recreated on my system each time it boots. because `mutableUsers = false`, there's no reason to _want_ to persist these.

for the record, `options.warnings.apply` _does_ work as a backdoor if absolutely necessary. not that i'd _recommend_ it, but that does give less urgency to figuring out the right UX around all this:
```nix
{ lib, ... }:
let
  ignored = [ "some\nwarning\ni don't want to see anymore" ];
in {
  options = {
    warnings = lib.mkOption {
      apply = builtins.filter (w: !(builtins.elem w ignored));
    };
  };
}
```
