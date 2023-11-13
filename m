From: "peterstorm" <peterstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cloudflared ` service doesn't correctly add `warp-routing` option to config file
Date: Mon, 13 Nov 2023 13:20:47 +0000
Message-ID: <267211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267211
X-GitHub-Login: peterstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hello,

Recently started using `cloudflared` on my homelab server, and when running it from the commandline, with my own supplied config file, `warp-routing` works perfectly, but then when trying `services.enable.cloudflared` and setting `warp-routing` to true, the setting is not reflected in the `cloudflared.yaml` file that is generated in the derivaton, and passed to the service at startup.

If you look at the `fullConfig` attribute, it doesn't seem like `warp-routing` is mentioned at all.

https://github.com/NixOS/nixpkgs/blob/85f1ba3e51676fa8cc604a3d863d729026a6b8eb/nixos/modules/services/networking/cloudflared.nix#L284

This is the code I used to enable `cloudflared`.

```nix
{config, pkgs, lib, ...}:

{
  services.cloudflared = {
    enable = true;
    tunnels = {
      "tunnelUUID" = {
        credentialsFile = "/var/lib/cloudflared/tunnelUUID.json";
        warp-routing.enabled = true;
        default = "http_status:404";
      };
    };
  };
}
```

Tunnel is reported `healthy` in the cloudflare dashboard, but when looking at logs when trying to access a private network, it explicitly says that warp routing is not enabled.

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable cloudflared, and enable `warp-routing`
2. check the nix store for the generated `cloudflared.yaml` file that is created by the derivation
3. verify that the yaml does _not_ include any `warp-routing` setting

### Expected behavior
For `warp-routing` to be included in the service configuration.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@bbigras

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20230929.f5892dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267211
