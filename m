From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncoid: incorrectly detects source dataset as non-existent
Date: Sat, 04 Nov 2023 23:48:54 +0000
Message-ID: <264071.c1793583098@nixpkgs.nixlore.dev>
In-Reply-To: <264071@nixpkgs.nixlore.dev>
References: <264071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264071#issuecomment-1793583098
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else coming here, you can apply the following to your configuration as a workaround until https://github.com/NixOS/nixpkgs/pull/265543 is merged

```nix
services.syncoid.service.serviceConfig.PrivateUsers = lib.mkForce false;
```
