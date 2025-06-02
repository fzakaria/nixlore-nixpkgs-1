From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 19:06:13 +0000
Message-ID: <379731.rc2121949344@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2121928178@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2121928178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121949344
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,52 @@
> [...]
> +    assertions = lib.singleton {
> +      assertion = !sshCfg.startAgent;
> +      message = ''
> +        `${sshOpts.startAgent}' (defined in ${lib.showFiles sshOpts.startAgent.files}) and `${opts.enable}' (defined in ${lib.showFiles opts.enable.files}) cannot both be enabled at the same time.
> +        These options conflict because only one ssh agent can be installed at a time.'';
> +    };
> +
> +    systemd.packages = [ cfg.package ];

```console
# systemctl status --user gcr-ssh-agent.service
● gcr-ssh-agent.service - GCR ssh-agent wrapper
     Loaded: loaded (/etc/systemd/user/gcr-ssh-agent.service; disabled; preset: ignored)
     Active: active (running) since Mon 2025-06-02 10:58:55 CEST; 10h ago
 Invocation: caa512bcb34949a0acecbb030855b083
TriggeredBy: ● gcr-ssh-agent.socket
   Main PID: 1478 (.gcr-ssh-agent-)
      Tasks: 4 (limit: 38279)
     Memory: 4.1M (peak: 6.2M)
        CPU: 402ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/gcr-ssh-agent.service
             ├─ 1478 /nix/store/i9yqvcsyqg2bij8qn9fqwy1i1jwyzjz5-gcr-4.4.0.1/libexec/gcr-ssh-agent --base-dir /run/user/1000/gcr
             └─28819 /nix/store/i0nlz4mcyxzxd96x5dv0zcy23z6xkvzy-openssh-10.0p2/bin/ssh-agent -D -a /run/user/1000/gcr/.ssh

jun 02 10:58:55 solaire systemd[1459]: Started GCR ssh-agent wrapper.
```

```console
# systemctl status --user gcr-ssh-agent.socket
● gcr-ssh-agent.socket - GCR ssh-agent wrapper
     Loaded: loaded (/etc/systemd/user/gcr-ssh-agent.socket; disabled; preset: ignored)
     Active: active (running) since Mon 2025-06-02 10:58:55 CEST; 10h ago
 Invocation: de272726fa0642f5841cbbd6717ec461
   Triggers: ● gcr-ssh-agent.service
     Listen: /run/user/1000/gcr/ssh (Stream)
      Tasks: 0 (limit: 38279)
     Memory: 8K (peak: 1.7M)
        CPU: 5ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/gcr-ssh-agent.socket

jun 02 10:58:55 solaire systemd[1459]: Starting GCR ssh-agent wrapper...
jun 02 10:58:55 solaire systemd[1459]: Listening on GCR ssh-agent wrapper.
```
