From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Mon, 20 Jan 2025 09:53:49 +0000
Message-ID: <287236.rc1922114825@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1843808807@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1843808807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1922114825
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -711,7 +711,7 @@ Use `services.pipewire.extraConfig` or `services.pipewire.configPackages` for Pi
>    and `services.kavita.settings.IpAddresses`. The file at `services.kavita.tokenKeyFile` now needs to contain a secret with
>    512+ bits instead of 128+ bits.
>  
> -- `services.netbird` now allows running multiple tunnels in parallel through [`services.netbird.tunnels`](#opt-services.netbird.tunnels).
> +- `services.netbird` now allows running multiple tunnels in parallel through [`services.netbird.tunnels`](#opt-services.netbird.clients).

@nazarewk sorry for the long delay on this PR. Unfortunately maintainers' resources are very tightly limited and unpredictable as almost everyone here is a volunteer doing this on their own time, so all of that is best effort -- sometimes this results in months and months of inactivity.

The correct way to address the changed option type is using `mkRenamedOptionModule` in `netbird.nix`:

```nix
  imports = [
    (lib.mkRenamedOptionModule [ "services" "netbird" "tunnels" ] [ "services" "netbird" "clients" ])
  ];
```

Old release notes should never be changed.
