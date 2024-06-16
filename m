From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add more systemd service hardening; move state dir in 24.05
Date: Sun, 16 Jun 2024 09:53:30 +0000
Message-ID: <292485.r2121303144@nixpkgs.nixlore.dev>
In-Reply-To: <292485@nixpkgs.nixlore.dev>
References: <292485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292485#pullrequestreview-2121303144
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I rebased this PR on `master` for testing and ran `nixosTests.vaultwarden`. 

It seems that every tests fails with

```
server # [   17.057818] vaultwarden[1060]: Error: Rocket.
server # [   17.059276] vaultwarden[1060]: [CAUSE] Bind(
server # [   17.059876] vaultwarden[1060]:     Os {
server # [   17.071526] vaultwarden[1060]:         code: 13,
server # [   17.072214] vaultwarden[1060]:         kind: PermissionDenied,
server # [   17.072977] vaultwarden[1060]:         message: "Permission denied",
server # [   17.073809] vaultwarden[1060]:     },
```

and additionally the vaultwarden.mysql test shows
```
mysql-start[970]: 2024-06-16  9:49:56 59 [Warning] Aborted connection 59 to db: 'bitwarden' user: 'bitwardenuser' host: 'localhost' (Got an error reading communication packets)
```
but unsure whether this is just because vaultwarden doesn't start at all.
