From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: missing systemd-sysupdated service
Date: Fri, 27 Jun 2025 11:49:44 +0000
Message-ID: <420485.c3012737406@nixpkgs.nixlore.dev>
In-Reply-To: <420485@nixpkgs.nixlore.dev>
References: <420485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420485#issuecomment-3012737406
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant option is here:
https://github.com/systemd/systemd/blob/v257-stable/meson_options.txt#L111C1-L113C63

```
option('sysupdated', type: 'combo', value : 'auto',
       choices : ['auto', 'enabled', 'disabled'],
       description : 'install the systemd-sysupdated service')
```

`withSysupdate` does exist here: https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/os-specific/linux/systemd/default.nix#L156

But `withSysupdated` is missing, so I think the goal is to add `withSysupdated` at the top along with:

at [this line](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/os-specific/linux/systemd/default.nix#L191)
```
assert withSysupdated -> withSysupdate;
```

and at [this line](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/os-specific/linux/systemd/default.nix#L560)
```
      (lib.mesonEnable "sysupdated" withSysupdated)
```
