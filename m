From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: allow overriding requireSigning/allowAddonSideload on wrapper
Date: Fri, 15 Mar 2024 21:11:38 +0000
Message-ID: <294369.c2000445424@nixpkgs.nixlore.dev>
In-Reply-To: <294369@nixpkgs.nixlore.dev>
References: <294369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294369#issuecomment-2000445424
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems the overlay needed to use:

```nix
.overrideAttrs (oldAttrs: {
  requireSigning = false;
  allowAddonSideload = true;
  gtk3 = pkgs.gtk3;
})
```

(gtk3 i needed to pass for it to get thru [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/wrapper.nix#L242).)

looks like the wrapper [gets passed to thunderbird/betterbird](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix#L3-L6), as those seem to break with this a firefox overlay:

```
    at /nix/store/gmkaw9nlnkv68nwb23s31yaalg5ymdma-source/lib/modules.nix:809:9:

    808|     in warnDeprecation opt //
    809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
        |         ^
    810|         inherit (res.defsFinal') highestPrio;

(stack trace truncated; use '--show-trace' to show the full trace)

error: function 'anonymous lambda' called with unexpected argument 'requireSigning'

at /nix/store/gmkaw9nlnkv68nwb23s31yaalg5ymdma-source/pkgs/applications/networking/mailreaders/betterbird/default.nix:1:1:

    1| { lib
        | ^
    2| , buildMozillaMach
```

... so perhaps that one could do with a similar change.
