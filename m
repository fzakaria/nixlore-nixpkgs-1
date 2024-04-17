From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama fails to run: read only file system
Date: Wed, 17 Apr 2024 06:55:40 +0000
Message-ID: <304531.c2060511841@nixpkgs.nixlore.dev>
In-Reply-To: <304531@nixpkgs.nixlore.dev>
References: <304531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304531#issuecomment-2060511841
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, a temporary workaround that I think should work is this nixos config:
``` nix
systemd.services.ollama.serviceConfig.DynamicUser = lib.mkForce false;
```
