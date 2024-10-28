From: "a-h" <a-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nebula Failed to start DNS server
Date: Mon, 28 Oct 2024 01:52:29 +0000
Message-ID: <291755.c2440338700@nixpkgs.nixlore.dev>
In-Reply-To: <291755@nixpkgs.nixlore.dev>
References: <291755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291755#issuecomment-2440338700
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me, is there a way to patch the NixOS service with this change until the PR is merged? I could really use this feature.

EDIT: Never mind...

```nix
  systemd.services."nebula@mesh".serviceConfig.CapabilityBoundingSet = lib.mkForce "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
  systemd.services."nebula@mesh".serviceConfig.AmbientCapabilities = lib.mkForce "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
```
