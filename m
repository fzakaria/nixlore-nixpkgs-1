From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a system service for ssh-tpm-agent
Date: Sat, 02 Nov 2024 11:46:46 +0000
Message-ID: <353096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353096
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `ssh-tpm-agent` is able to install services onto the target system to generate host keys and enable a socket for communication. I was wondering if the same could also be done in NixOS, by having a `service.ssh-tpm.agent` which can be enabled. I tried to replicate the services [ssh-tpm-genkeys.service](https://github.com/Foxboron/ssh-tpm-agent/blob/master/contrib/services/system/ssh-tpm-genkeys.service), [ssh-tpm-agent.service](https://github.com/Foxboron/ssh-tpm-agent/blob/master/contrib/services/system/ssh-tpm-agent.service), and the socket [ssh-tpm-agent.socket](https://github.com/Foxboron/ssh-tpm-agent/blob/master/contrib/services/system/ssh-tpm-agent.socket), together with a [modification to sshd](https://github.com/Foxboron/ssh-tpm-agent/blob/master/contrib/sshd/10-ssh-tpm-agent.conf) to enable the generated keys
```nix
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.ssh-tpm-agent;
  # socket = "/run/ssh-tpm-agent/socket";
  socket = "/var/tmp/ssh-tpm-agent.sock";
in
{
  options.services.ssh-tpm-agent = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Start the SSH TPM agent on login.
      '';
    };

    package = lib.mkPackageOption pkgs "ssh-tpm-agent" { };
  };

  config = lib.mkIf cfg.enable {
    security.tpm2 = {
      enable = lib.mkDefault true;
      pkcs11.enable = lib.mkDefault true;
    };

    environment.systemPackages = [ cfg.package ];

    systemd = {
      packages = [ cfg.package ];

      # System services
      services = {
        ssh-tpm-genkeys = rec {
          description = "SSH TPM Key Generation";
          unitConfig = {
            Description = description;
            ConditionPathExists = [
              "|!/etc/ssh/ssh_tpm_host_ecdsa_key.tpm"
              "|!/etc/ssh/ssh_tpm_host_ecdsa_key.pub"
              "|!/etc/ssh/ssh_tpm_host_rsa_key.tpm"
              "|!/etc/ssh/ssh_tpm_host_rsa_key.pub"
            ];
          };
          serviceConfig = {
            Type = "oneshot";
            ExecStart = ''${cfg.package}/bin/ssh-tpm-keygen -A'';
            RemainAfterExit = "yes";
          };
        };

        ssh-tpm-agent = {
          unitConfig = {
            ConditionEnvironment = "!SSH_AGENT_PID";
            Description = "ssh-tpm-agent service";
            Documentation = "man:ssh-agent(1) man:ssh-add(1) man:ssh(1)";
            Wants = "ssh-tpm-genkeys.service";
            After = [
              "ssh-tpm-genkeys.service"
              "network.target"
              "sshd.target"
            ];
            Requires = "ssh-tpm-agent.socket";
          };

          serviceConfig = {
            ExecStart = "${cfg.package}/bin/ssh-tpm-agent --key-dir /etc/ssh";
            PassEnvironment = "SSH_AGENT_PID";
            KillMode = "process";
            Restart = "always";
          };

          wantedBy = [ "multi-user.target" ];
        };
      };
      sockets = {
        ssh-tpm-agent = {
          unitConfig = {
            Description = "SSH TPM agent socket";
            Documentation = "man:ssh-agent(1) man:ssh-add(1) man:ssh(1)";
          };

          socketConfig = {
            ListenStream = socket;
            SocketMode = "0600";
            Service = "ssh-tpm-agent.service";
          };

          wantedBy = [ "sockets.target" ];
        };
      };

      # User services
      user = {
        services.ssh-tpm-agent = {
          unitConfig = {
            ConditionEnvironment = "!SSH_AGENT_PID";
            Description = "ssh-tpm-agent service";
            Documentation = "man:ssh-agent(1) man:ssh-add(1) man:ssh(1)";
            Requires = "ssh-tpm-agent.socket";
          };

          serviceConfig = {
            Environment = "SSH_AUTH_SOCK=%t/ssh-tpm-agent.sock";
            ExecStart = "${cfg.package}/bin/ssh-tpm-agent";
            PassEnvironment = "SSH_AGENT_PID";
            SuccessExitStatus = "2";
            Type = "simple";
          };

          wantedBy = [ "default.target" ];
        };
        sockets.ssh-tpm-agent = {
          unitConfig = {
            Description = "SSH TPM agent socket";
            Documentation = "man:ssh-agent(1) man:ssh-add(1) man:ssh(1)";
          };

          socketConfig = {
            ListenStream = "%t/ssh-tpm-agent.sock";
            SocketMode = "0600";
            Service = "ssh-tpm-agent.service";
          };

          wantedBy = [ "sockets.target" ];
        };
      };
    };

    services.openssh.extraConfig = ''
      HostKeyAgent ${socket}
      HostKey /etc/ssh/ssh_tpm_host_ecdsa_key.pub
      HostKey /etc/ssh/ssh_tpm_host_rsa_key.pub
    '';
  };
}

```
<s>The services are also running without any issue, but when I run `sudo ssh-tpm-hostkeys` I get a `2024/11/02 12:36:56 dial unix /var/tmp/ssh-tpm-agent.sock: connect: connection refused`.</s>

**EDIT** add a config for the potential service inspired by the [yubikey-agent](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/security/yubikey-agent.nix) and added a user service and socket. The only deviation is that I can not replicate the `Also=ssh-agent.socket` in the [user ssh-tpm-agent.service](https://github.com/Foxboron/ssh-tpm-agent/blob/master/contrib/services/user/ssh-tpm-agent.service), so I opted for a `wantedBy = [ "default.target" ]`. The only "issue" currently present, is to move the socket to a different location.

### Steps To Reproduce
<s>
Steps to reproduce the behavior:
1. Add the aforementioned config to your setup
2. Build your system
3. Check that all services have started
4. Run  `sudo ssh-tpm-hostkeys`
</s>
It was a type in the socket name...

### Expected behavior
A list of keys found on the host should be displayed

### Additional context
Currently the socket is expected to be at `/var/tmp/ssh-tpm-agent.sock`. It would be nice to be able to move it to `/run/ssh-tpm-agent/socket`, so it follows a more similar schema like the other sockets. This would need a modification to the source code, since the path is hard coded.

### Notify maintainers

@stigtsp, Could you look over the system config and tell me if I did something wrong and if it would make sense to move that to a `services.ssh-tpm-agent`?

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.05 (Uakari), 24.05.20241028.64b80bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/vpzg5qjqwl76ichhjwwgmwc8v3j369q5-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353096
