From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.rsyncd.port` doesn't change the port
Date: Thu, 10 Oct 2024 00:23:59 +0000
Message-ID: <304293.c2403662095@nixpkgs.nixlore.dev>
In-Reply-To: <304293@nixpkgs.nixlore.dev>
References: <304293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304293#issuecomment-2403662095
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently working on a fix but stumbled unto an issue. To ensure retrocompat i defined the new settings type to be:

```nix
type = lib.types.oneOf [
  (pkgs.formats.ini { }).type # Retrocompatibility
  settingsFormat.type
];
```

When i test it with an old format config (i.e .global and other sections at the same level), it succeeds, but once I switch the order of types it fails, complaining about `global` not being a valid key. Testing against the iniWithGlobalSection will result in the opposite behaviour, the above code fails (sections.backup' is not of type `INI atom`), while the swapped version works.

Tested oneOf's behaviour with primitives and that worked as expected... are file types not supposed to be used with it? Is there an alternative?
