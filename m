From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 21 Jul 2025 19:36:09 +0000
Message-ID: <416840.c3098179549@nixpkgs.nixlore.dev>
In-Reply-To: <416840@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#issuecomment-3098179549
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long wait, I'm quite busy with life so no need to wait for my feedback going forward.
But I was wondering if we can use the same function to generate `main.cf` and `master.cf`, e.g. a function `generateCfFile` used like
```nix
concatStringsSep "\n" (mapAttrsToList (name: value: ''
  ln -sf ${generateCfFile value} /var/lib/postfix/conf/${name}.cf
'') cfg.settings)
```
