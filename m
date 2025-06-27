From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Fri, 27 Jun 2025 06:38:39 +0000
Message-ID: <399266.c3011870621@nixpkgs.nixlore.dev>
In-Reply-To: <399266@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#issuecomment-3011870621
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition, `systemd-analyze security` gives this module a 6.1 exposure or `MEDIUM` security rating. Some other services such as `grafana`, `unifi`, and `nginx` have much better ratings (1.4-2.1), so potentially some of the hardening used there could be carried over here.

I only mention this since this is a service which people are likely to actually expose when self hosting.

EDIT:
Ok, some analysis reveals that we can almost definitely add the following to the serivice:
```
LockPersonality = true;
MemoryDenyWriteExecute = true; # unless there is a JIT compiled language in use?
# the next two are directly suggested by systemd man page
SystemCallFilter=@system-service
SystemCallErrorNumber=EPERM
```
and potentially the following:
```
AmbientCapabilities = "";
CapabilityBoundingSet = "";
PrivateUsers = true;
RestrictNamespaces = true;
```
If either of the `capabilities` options break the service it would be better to granularly add what is needed rather than just including everything.
