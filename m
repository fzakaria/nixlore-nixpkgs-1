From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Mon, 14 Jul 2025 23:06:26 +0000
Message-ID: <399266.c3071289563@nixpkgs.nixlore.dev>
In-Reply-To: <399266@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#issuecomment-3071289563
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to get it to a score of 1.1 by adding the following:

```nix
{
  CapabilityBoundingSet = "";
  LockPersonality = true;
  PrivateIPC = true;
  PrivateUsers = true;
  ProcSubset = "pid";
  ProtectProc = "invisible";
  RestrictAddressFamilies = [
    "AF_INET"
    "AF_INET6"
    "AF_UNIX"
  ];
  RestrictNamespaces = true;
  SystemCallArchitectures = "native";
  SystemCallErrorNumber = "EPERM";
  SystemCallFilter = [
    "@system-service"
    "~@privileged"
    "~@resources"
  ];
}
```
 
The remaining options reported by `systemd-analyze security` are:
* `RootDirectory=/RootImage=`
* `MemoryDenyWriteExecute=` (Node.js needs this to be `false`)
* `RestrictAddressFamilies=~AF_UNIX` (required by Node.js)
* `RestrictAddressFamilies=~AF_(INET|INET6)` (required for network)
* `PrivateNetwork=` (required for network)
* `DeviceAllow=`
* `IPAddressDeny=`
* `UMask=`
