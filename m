From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian requires Electron 25 now EOL
Date: Tue, 02 Jan 2024 09:07:05 +0000
Message-ID: <273611.c1873762729@nixpkgs.nixlore.dev>
In-Reply-To: <273611@nixpkgs.nixlore.dev>
References: <273611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273611#issuecomment-1873762729
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stumbled across this issue trying to add `obsidian` to my home-manager config using Nix flakes. Thanks for bumping Obsidian to 1.5.3 with https://github.com/NixOS/nixpkgs/pull/277002.

The following snippet added to the flake let me proceed using it:

```
  nixpkgs = {
    config = {
      allowUnfree = true;
      permittedInsecurePackages = pkgs.lib.optional (pkgs.obsidian.version == "1.5.3") "electron-25.9.0";
    };
  };

```

Right now getting the root cause fixed is somewhat _postponed_ by the Obsidian people: https://forum.obsidian.md/t/electron-25-is-now-eol-please-upgrade-to-a-newer-version/72878/4
