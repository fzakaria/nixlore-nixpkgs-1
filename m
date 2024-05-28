From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Tue, 28 May 2024 22:48:11 +0000
Message-ID: <314440.rc1617968435@nixpkgs.nixlore.dev>
In-Reply-To: <314440.rc1617738982@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.rc1617738982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1617968435
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -0,0 +1,515 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services = let
> +      commonConfig = serviceName:
> +        {
> +          environment = env // {
> +            RUST_BACKTRACE = "1";
> +            RUST_LOG = mkDefault "info";

No, I don't think it's necessary, I took it from https://app.radicle.xyz/nodes/seed.radicle.garden/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5/tree/systemd/radicle-node.service#L24 and left it in case some hardening options were causing troubles, but I guess it does not belong to a production environment.
I'll remove [RUST_BACKTRACE](https://doc.rust-lang.org/std/backtrace/), I can always set it on my personal config if need be.
