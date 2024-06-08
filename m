From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-deluge-exporter: init at 2.4.0-unstable-2024-06-02
Date: Sat, 08 Jun 2024 22:15:07 +0000
Message-ID: <317107.rc1632120500@nixpkgs.nixlore.dev>
In-Reply-To: <317107@nixpkgs.nixlore.dev>
References: <317107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317107#discussion_r1632120500
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26344,6 +26344,7 @@ with pkgs;
>    prometheus-collectd-exporter = callPackage ../servers/monitoring/prometheus/collectd-exporter.nix { };
>    prometheus-consul-exporter = callPackage ../servers/monitoring/prometheus/consul-exporter.nix { };
>    prometheus-dcgm-exporter = callPackage ../servers/monitoring/prometheus/dcgm-exporter { };
> +  prometheus-deluge-exporter = callPackage ../servers/monitoring/prometheus/deluge-exporter.nix { };

About the failing pkgs/by-name check you mentioned earlier, I'd like you to have a look at https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md. Nixpkgs is moving towards using these as the default package location, and new packages are not allowed to go into `top-level/all-packages.nix` (with some exceptions). The only action required is to move `pkgs/servers/monitoring/prometheus/deluge-exporter.nix` to `pkgs/by-name/de/deluge-exporter/package.nix` and delete the entry from `all-packages.nix`. The check should run fine after this.
