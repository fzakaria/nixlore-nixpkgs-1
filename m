From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/goldwarden: init, goldwarden: package GUI
Date: Wed, 13 Mar 2024 23:24:51 +0000
Message-ID: <293117.rc1524025050@nixpkgs.nixlore.dev>
In-Reply-To: <293117.patch.7ffcd69c1ff9@nixpkgs.nixlore.dev>
References: <293117@nixpkgs.nixlore.dev> <293117.patch.7ffcd69c1ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293117#discussion_r1524025050
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/goldwarden.nix b/nixos/modules/programs/goldwarden.nix
> @@ -0,0 +1,36 @@
> [...]
> +in
> +{
> +  options.programs.goldwarden = {
> +    enable = lib.mkEnableOption "Goldwarden";
> +    package = lib.mkPackageOption pkgs "goldwarden" {};
> +  };
> +
> +  config = lib.mkIf cfg.enable {

```suggestion
  config = lib.mkIf cfg.enable {
      assertions = [{ 
         assertion = !config.programs.ssh.startAgent;
         message = "Only one ssh-agent can be used at a time.";
      }];
```

Optionally also include another Option for not setting `SSH_AUTH_SOCK`, incase a User might want to use a different agent.
