From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian requires Electron 25 now EOL
Date: Sat, 16 Dec 2023 08:04:00 +0000
Message-ID: <273611.c1858755633@nixpkgs.nixlore.dev>
In-Reply-To: <273611@nixpkgs.nixlore.dev>
References: <273611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273611#issuecomment-1858755633
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that Obsidian are saying they are aware of the issue and that they will but the Electron version in the "next public release" (whenever that is), I'm adding this to my configuration.nix for now:

```
{
  nixpkgs.config.permittedInsecurePackages =
    lib.optional (pkgs.obsidian.version == "1.4.16") "electron-25.9.0";
}
```

Whenever a new version of obsidian lands, the exception won't hold anymore, automatically. If it needs to be extended I'll know.
