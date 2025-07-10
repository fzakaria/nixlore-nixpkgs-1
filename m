From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules: add nominatim module and test
Date: Thu, 10 Jul 2025 10:14:02 +0000
Message-ID: <420050.rc2197247897@nixpkgs.nixlore.dev>
In-Reply-To: <420050.patch.5cd09e28ae7d@nixpkgs.nixlore.dev>
References: <420050@nixpkgs.nixlore.dev> <420050.patch.5cd09e28ae7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420050#discussion_r2197247897
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nominatim.nix b/nixos/tests/nominatim.nix
> @@ -0,0 +1,187 @@
> [...]
> +
> +  nodes = {
> +    # nominatim - self contained host
> +    nominatim =
> +      { config, pkgs, ... }:
> +      {
> +        # Nominatim
> +        services.nominatim = {

Is it possible to access the service from the host machine? I tried forwarding the ports, but it refuses my connection:

```nix
virtualisation.forwardPorts = [
  {
    host.port = 9090;
    guest.port = 80;
  }
];
```

```
nominatim # [  121.275089] refused connection: IN=eth0 OUT= MAC=52:54:00:12:34:56:52:55:0a:00:02:02:08:00 SRC=10.0.2.2 DST=10.0.2.15 LEN=44 TOS=0x00 PREC=0x00 TTL=64 ID=18 PROTO=TCP SPT=57504 DPT=80 WINDOW=65535 RES=0x00 SYN URGP=0
```
