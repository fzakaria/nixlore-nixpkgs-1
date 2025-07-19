From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale: run `tailscale up` when in Stopped status, run tailscaled-set after tailscaled-autoconnect
Date: Sat, 19 Jul 2025 06:08:31 +0000
Message-ID: <409924.c3091922397@nixpkgs.nixlore.dev>
In-Reply-To: <409924@nixpkgs.nixlore.dev>
References: <409924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409924#issuecomment-3091922397
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- If tailscale state is `Stopped` (from having `tailscale down` ran):
- If `extraSetFlags` are defined (or any flags were changed since the original `tailscale up`):
- `tailscale up` as issued by `tailscaled-autoconnect.service` will fail with something like:

```console
Jul 19 13:16:37 sgp1 systemd[1]: Starting tailscaled-autoconnect.service...
Jul 19 13:16:37 sgp1 tailscaled-autoconnect-start[605874]: Server needs authentication, sending auth key.
Jul 19 13:16:37 sgp1 tailscaled-autoconnect-start[605918]: Error: changing settings via 'tailscale up' requires mentioning all
Jul 19 13:16:37 sgp1 tailscaled-autoconnect-start[605918]: non-default flags. To proceed, either re-run your command with --reset or
Jul 19 13:16:37 sgp1 tailscaled-autoconnect-start[605918]: use the command below to explicitly mention the current value of
Jul 19 13:16:37 sgp1 tailscaled-autoconnect-start[605918]: all non-default settings:
Jul 19 13:16:37 sgp1 tailscaled-autoconnect-start[605918]:         tailscale up --auth-key=tskey-auth-kfdasfda1CNTRL-blah --advertise-exit-node --ssh
Jul 19 13:16:37 sgp1 systemd[1]: tailscaled-autoconnect.service: Main process exited, code=exited, status=1/FAILURE

```

because:

```
With no flags, "tailscale up" brings the network online without
changing any settings. (That is, it's the opposite of "tailscale
down").

If flags are specified, the flags must be the complete set of desired
settings. An error is returned if any setting would be changed as a
result of an unspecified flag's default value, unless the --reset flag
is also used. (The flags --auth-key, --force-reauth, and --qr are not
considered settings that need to be re-specified when modifying
settings.)
```

I think this should wait until after #396399 and create a new case statement for 'Stopped' that calls only `tailscale up`
