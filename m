From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable ROCm support
Date: Thu, 22 Aug 2024 12:40:33 +0000
Message-ID: <296468.c2304572044@nixpkgs.nixlore.dev>
In-Reply-To: <296468@nixpkgs.nixlore.dev>
References: <296468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296468#issuecomment-2304572044
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I can just add this to my config?

Sure, like `environment.systemPackages = [ (btop.override { ... }) ]`. You can use it in scripts too:

```
let
  btop' = btop.override { ... };
in
writeScriptBin "do-something" ''
  # something
  # ...
  ${lib.getExe btop'}
  # ...
  # something else
''
```

et cetera (`btop` is here only as an example). If you wish to enable `rocmSupport` for an entire NixOS configuration, you can set `nixpkgs.config.rocmSupport = true`. All of that should be documented in https://nixos.org/manual/nixpkgs/unstable/ (in a more general form)
