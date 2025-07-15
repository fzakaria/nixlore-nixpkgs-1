From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Tue, 15 Jul 2025 21:18:11 +0000
Message-ID: <412029.c3075716120@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3075716120
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, after trying to use it to generate zellij configuration, I noticed something that does not look right: 

This:
 ```nix
      ".config/zellij/config.kdl".source = settingsFormat.generate "zellij-config" [
        (node "simplified_ui" null [true] {} [])
      ];
```

Gives me this: 

```kdl
simplified_ui #true {
}
```

I would expect the aforementioned nix code to generate this instead:
```kdl
simplified_ui # true;
```
Passing in a null value to `children` does not seem to work either, and makes `jsonkdl` crash with: 
```console
╰─󰁔 nix log /nix/store/7l8zdcvnw9ljj41japjfyqdcn9sbk7li-zellij-config.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/7l8zdcvnw9ljj41japjfyqdcn9sbk7li-zellij-config.drv^*'
Error: Conversion(InvalidStructure("document root must be json array"))
```

It does not seem like it's possible to generate top-level nodes at all, and unit tests do not test for this specific case either.

EDIT: It actually seems that they are equivalent, sorry! I was using the wrong version, so this entire comment is essentially a nitpick (feel free to ignore)
