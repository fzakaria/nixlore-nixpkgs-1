From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale: run `tailscale up` when in Stopped status, run tailscaled-set after tailscaled-autoconnect
Date: Sat, 24 May 2025 13:55:56 +0000
Message-ID: <409924.r2866318723@nixpkgs.nixlore.dev>
In-Reply-To: <409924@nixpkgs.nixlore.dev>
References: <409924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409924#pullrequestreview-2866318723
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great :slightly_smiling_face: 

I forgot to mention but this still requires manual intervention to trigger: `tailscale down`.
But from what I can tell the status is only `Stopped` after running `tailscale down`.

Thankfully rerunning `tailscale up` with an expired auth-key works if the device was already authenticated. So definitely better than before as you now can just run `tailscale down` and restart the `tailscaled-autoconnect` service.

---

Generally it's probably a better idea to use `authKeyFile` only for logging in + connecting and `extraSetFlags` for things like `advertise-routes`.

I noticed that there is no dependency between the `autoconnect` and the `set` service. If both are configured, `set` should be run after `autoconnect`, as the first `tailscale up` overrides any prior settings changes by `tailscale set` ([see](https://github.com/NixOS/nixpkgs/pull/309551#discussion_r1759749867)):

```nix
systemd.services.tailscaled-set.after = ["tailscaled-autoconnect.service"];
```

Reviewed-by: DerRockWolf <DerRockWolf@users.noreply.github.com>
