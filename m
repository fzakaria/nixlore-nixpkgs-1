From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/test-driver: add wait_for_unit_active_state function
Date: Thu, 03 Apr 2025 15:01:28 +0000
Message-ID: <395622.rc2027204401@nixpkgs.nixlore.dev>
In-Reply-To: <395622.patch.1c4bf04a5a31@nixpkgs.nixlore.dev>
References: <395622@nixpkgs.nixlore.dev> <395622.patch.1c4bf04a5a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395622#discussion_r2027204401
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/unit-active-state.nix b/nixos/tests/nixos-test-driver/unit-active-state.nix
> @@ -0,0 +1,57 @@
> +{
> +  name = "nixos-test-driver.unit-active-state";
> +  nodes.machine =
> +    { pkgs, ... }:
> +    {
> +      systemd.services.test = {
> +        serviceConfig.Type = "notify-reload";
> +        path = [ pkgs.systemd ];

```suggestion
    { config, ... }:
    {
      systemd.services.test = {
        serviceConfig.Type = "notify-reload";
        path = [ config.systemd.package ];
```
