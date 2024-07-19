From: "Sntx626" <Sntx626@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Fri, 19 Jul 2024 23:33:37 +0000
Message-ID: <264454.c2240679074@nixpkgs.nixlore.dev>
In-Reply-To: <264454@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#issuecomment-2240679074
X-GitHub-Login: Sntx626
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous force-pushes to this branch must have removed the module added [in this merged PR](https://github.com/nyabinary/nixpkgs/pull/2). I've opened up a [follow up PR](https://github.com/nyabinary/nixpkgs/pull/4) to re-add the module.

After that is merged into this PR, you should be able to enable to module with:

```nix
services.portmaster = {
  enable = true;

  # Expose the Portmaster UI at `127.0.0.1:817`
  devmode.enable = true;
};
```

As described above, the full portmaster app probably needs a FHS-wrapper to work. That's why it shouldn't be a goal of this initial PR (IMO).
