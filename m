From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 19:33:31 +0000
Message-ID: <379731.rc2121996963@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2121928178@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2121928178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121996963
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

I'm unsure. Maybe it was because I already enabled it before? But even when disabling it it still semeed to work properly. 

I made another person test it, and it did not seem to autostart for them. I know that NixOS' systemd support can be pretty iffy at times, so that might be the reason, although im unsure.

Did the suggestion you sent work for you? It seemed to be set in the service but perhaps it does not actually read the service file itself in the implementation, hence why we have to set it explicitely in nix code. Regardless if it works, we'll just include it.
