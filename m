From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 19:00:34 +0000
Message-ID: <379731.rc2121940135@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2121928178@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2121928178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121940135
X-GitHub-Login: JohnRTitor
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

well, it's in still in `out` as `lib` hasn't been seperated yet.

![image](https://github.com/user-attachments/assets/f4398b9e-0f69-4393-8b7c-78bf53b75231)
 
 Anyways, with this patch, system starts flawlessly. And you can see the service being added to system closure if you have nh installed.
