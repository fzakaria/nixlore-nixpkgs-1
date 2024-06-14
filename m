From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama: only sometimes running on GPU
Date: Fri, 14 Jun 2024 07:42:40 +0000
Message-ID: <319303.c2167433300@nixpkgs.nixlore.dev>
In-Reply-To: <319303@nixpkgs.nixlore.dev>
References: <319303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319303#issuecomment-2167433300
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The link seems to indicate that this is actually due to an nvidia driver bug, so this is a little outside of what I can meaningfully fix.

However, I could add something like this to ollama's service module as a workaround:
``` nix
 powerManagement.powerUpCommands = lib.mkIf (cfg.acceleration == "cuda")
    "rmmod nvidia_uvm && modprobe nvidia_uvm";
```

I would appreciate it if you tested it first to confirm that it actually solves your problem, before I add it to nixpkgs.
Just add the following to your `configuration.nix` or equivalent file and rebuild nixos:
``` nix
 powerManagement.powerUpCommands = "rmmod nvidia_uvm && modprobe nvidia_uvm";
```
