From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Sun, 16 Mar 2025 15:13:40 +0000
Message-ID: <380731.rc1997640784@nixpkgs.nixlore.dev>
In-Reply-To: <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1997640784
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,95 @@
> [...]
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [
> +    BonusPlay
> +    arunoruto
> +  ];
> +
> +  options.services.beszel.agent = {

I just ran the agent on a system with an AMD iGPU to test the `rocm-smi` integration. It seems to work, but only when the correct port has been opened. I suggest to add an `openFirewall` option:

```nix
# in the options sections
openFirewall = lib.mkEnableOption "Open the firewall port 45876.";
# and add the following in the config sections
networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
  (if (builtins.hasAttr "PORT" cfg.environment) then cfg.environment.PORT else 45876)
];
```

~~The only complicated thing is, users could specify a custom port via the environment setting and the variable `PORT`. Checking if the key `PORT` is present in `cfg.environment` and putting it in the list, instead of `45876` would be the best option, and I will look into it later :)~~
Nevermind, just updated the line with the correct option, but I haven't tested it yet in production, just in the repl!
