From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptsd: build iptsd-calibrate
Date: Thu, 14 Dec 2023 00:56:18 +0000
Message-ID: <274016.c1854925358@nixpkgs.nixlore.dev>
In-Reply-To: <274016@nixpkgs.nixlore.dev>
References: <274016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274016#issuecomment-1854925358
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea what could be done in the NixOS module side. It's an interactive app that you'd launch manually. The app outputs measured values (tailored to your finger shape), which you need to manually convert to NixOS configuration like this:

```nix
{ ... }: {
  # Replace with `services.iptsd.config` when using NixOS builtin module
  microsoft-surface.ipts.config = {
    Contacts = {
      SizeMin = 0.600;
      SizeMax = 1.500;
      AspectMin = 1.000;
      AspectMax = 2.500;
    };
  };
}
```
