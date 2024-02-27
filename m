From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nebula Failed to start DNS server
Date: Tue, 27 Feb 2024 08:11:19 +0000
Message-ID: <291755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291755
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Due to some permission issues with the systemd service created in the nebula module, using a lighthouse as a DNS server as described in https://nebula.defined.net/docs/guides/using-lighthouse-dns/ does not work, as there is a permissions issue:

```console
Feb 27 08:07:01 nixos.qcow2.gz-s-1vcpu-512mb-10gb-sfo3-01 nebula[3456]: time="2024-02-27T08:07:01Z" level=info msg="Starting DNS responder" dnsListener="[::]:53"
Feb 27 08:07:01 nixos.qcow2.gz-s-1vcpu-512mb-10gb-sfo3-01 nebula[3456]: time="2024-02-27T08:07:01Z" level=error msg="Failed to start server: listen udp 0.0.0.0:53: bind: permission denied\n "
```

### Steps To Reproduce
Use the following nebula config
```nix
  services.nebula.networks.home = {
    enable = true;
    isLighthouse = true;
    isRelay = true;

    cert = config.age.secrets.lighthouseNebulaCert.path; # lighthouse.crt
    key = config.age.secrets.lighthouseNebulaKey.path; # lighthouse.key
    ca = config.age.secrets.nebulaCaCert.path; # ca.crt

    settings.lighthouse = {
      serve_dns = true;
      dns = {
        host = "[::]";
        port = 53;
      };
    };
    firewall.inbound = [{
      port = 53;
      proto = "udp";
      host = "any";
    }];
  };

  networking.firewall.allowedUDPPorts = [ 4242 53 ];
```

Note the message in `systemctl status nebula@home.service`:

```console
Feb 27 08:07:01 nixos.qcow2.gz-s-1vcpu-512mb-10gb-sfo3-01 nebula[3456]: time="2024-02-27T08:07:01Z" level=info msg="Starting DNS responder" dnsListener="[::]:53"
Feb 27 08:07:01 nixos.qcow2.gz-s-1vcpu-512mb-10gb-sfo3-01 nebula[3456]: time="2024-02-27T08:07:01Z" level=error msg="Failed to start server: listen udp 0.0.0.0:53: bind: permission denied\n "
```

### Expected behavior
The DNS server should start.

### Notify maintainers
@numinit 
@Jaculabilis 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 24.05 (Uakari), 24.05.20240131.5ad9903`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291755
