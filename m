From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/open-webui: 500: Internal Error caused by RuntimeError: Could not determine home directory
Date: Sun, 30 Aug 2026 11:35:53 +0000
Message-ID: <411914.c5468438398@nixpkgs.nixlore.dev>
In-Reply-To: <411914@nixpkgs.nixlore.dev>
References: <411914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411914#issuecomment-5468438398
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like chromadb tries to download some embedding models and that fails when HOME is unset. I am unsure why that issue does not also occur after a nixos-switch, but setting
```
  services.open-webui.environment = {
    HOME = config.services.open-webui.stateDir;
  };
```
which is more or less the same as suggested above and in #557729 fixes the issue.

Edit: With this change the issue also "stays fixed" across reboots.
