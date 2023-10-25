From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jitsi-videobridge: Enable upstream Jitsi STUN server by default if no NAT address config has been set
Date: Wed, 25 Oct 2023 21:01:28 +0000
Message-ID: <263438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263438
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently Jitsi video bridge does not work by default if set up on a system behind a NAT (a container in my case) – even if port forwarding for :4443 and :10000/udp has been correctly set up. The reason for this is because Jitsi video bridge needs to know its public IP addresses for ICE / NAT traversal / TURN. For this reason, upstream Jitsi video bridge includes a reference to a STUN server run by the Jitsi meet project that Jitsi Meet instances can use to discover their public IP addresses ([Example in their official Docker image](https://github.com/jitsi/docker-jitsi-meet/blob/8555fe1c4a7ea434960ec61e7774f1091400d16a/jvb/rootfs/defaults/jvb.conf#L6)).

I believe that Jitsi video bridge as shipped with NixOS (which is pretty awesome, btw!) should also use these STUN servers by default to reduce risk of misconfiguration by users and make Jitsi Meet work more OOTB in NATed environments.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run NixOS behind a NAT
2. Enable `services.jitsi-meet.enable`, setting the public hostname
3. Ensure port forwarding for ports :4443 and :10000/udp has been set up
4. Observe A/V not working in Jitsi Meet giving the generic *The bridge channel has been disconnected and thus video quality is limited to its lowest setting.* error and mumbling something about ICE in browser logs

### Expected behavior
This particular footgun should be avoided for users that have not manually set their instance public IP addresses by having  
`services.jitsi-videobridge.extraProperties`  
default to
`{ "org.ice4j.ice.harvest.STUN_MAPPING_HARVESTER_ADDRESSES" = "meet-jit-si-turnrelay.jitsi.net:443"; }`
for users that have not set either `services.jitsi-videobridge.nat.localAddress` or `services.jitsi-videobridge.nat.publicAddress` (whose mutual presence is already assured in the configuration using an assert).

### Additional context
Current nix expression only setting any `services.jitsi-videobridge.extraProperties` if static IP addresses are provided is here:
https://github.com/NixOS/nixpkgs/blob/945559664c1dc5836173ee12896ba421d9b37181/nixos/modules/services/networking/jitsi-videobridge.nix#L214-L217

I'd submit a PR for this, but I don’t know what the idiomatic nix expression to only set the suggested default value for `"org.ice4j.ice.harvest.STUN_MAPPING_HARVESTER_ADDRESSES` if no static addresses have been provided is.

### Notify maintainers

@cleeyv @ryantm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.120-xen, NixOS, 23.05 (Stoat), 23.05.4448.5550a85a087c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263438
