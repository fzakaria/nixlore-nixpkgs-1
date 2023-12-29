From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: init
Date: Fri, 29 Dec 2023 01:47:03 +0000
Message-ID: <277442.rc1437945198@nixpkgs.nixlore.dev>
In-Reply-To: <277442.patch.67a799c40f1e@nixpkgs.nixlore.dev>
References: <277442@nixpkgs.nixlore.dev> <277442.patch.67a799c40f1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277442#discussion_r1437945198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -0,0 +1,41 @@
> [...]
> +        description = "Server for local large language models";
> +        after = [ "network.target" ];
> +        environment = {
> +          HOME = "/var/lib/ollama";
> +          OLLAMA_MODELS = "/var/lib/ollama/models";
> +        };
> +        serviceConfig = {
> +          ExecStart = "${pkgs.ollama}/bin/ollama serve";

```suggestion
          ExecStart = "${lib.getExe pkgs.ollama} serve";
```
