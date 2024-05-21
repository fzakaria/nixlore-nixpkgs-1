From: "lugeha" <lugeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gns3-server: fix ubridge support
Date: Tue, 21 May 2024 06:07:27 +0000
Message-ID: <303442.c2121818372@nixpkgs.nixlore.dev>
In-Reply-To: <303442@nixpkgs.nixlore.dev>
References: <303442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303442#issuecomment-2121818372
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some testing. This is the minimal set of hardening to remove to make uBridge work.

```
systemd.services.gns3-server.serviceConfig = let
  f = lib.mkForce false;
in {
  DynamicUser = f;
  NoNewPrivileges = f;
  RestrictSUIDSGID = f;
};
```

Might as well keep any protections that can be on turned on.
