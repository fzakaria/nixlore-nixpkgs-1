From: "kylemanna" <kylemanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Tue, 19 Aug 2025 05:42:45 +0000
Message-ID: <383225.c3199281591@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3199281591
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chiming in here as I ran in to this problem and was able to fix by clearing `BindPaths` on 25.05 and copy the state data over from a Technitium pkg I had maintained in the past.

```
  systemd.services.technitium-dns-server.serviceConfig = {
    BindPaths = lib.mkForce [];
  };
```
