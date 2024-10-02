From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimageTools.wrapType2: make overrideable
Date: Wed, 02 Oct 2024 16:11:54 +0000
Message-ID: <345717.c2389068932@nixpkgs.nixlore.dev>
In-Reply-To: <345717@nixpkgs.nixlore.dev>
References: <345717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345717#issuecomment-2389068932
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a pretty ugly workaround you could do:

```nix
arduino-ide.override {
  appimageTools = appimageTools // {
    wrapType2 =
      args:
      appimageTools.wrapType2 (args // { extraPkgs = pkgs: args.extraPkgs pkgs ++ [ pkgs.python3 ]; });
  };
}
```

This method overrides the builder itself to inject the extra logic into it. This should work with other types of builders too.
