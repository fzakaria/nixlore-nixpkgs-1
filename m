From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Cleanup old deprecation warnings
Date: Wed, 05 Jun 2024 21:38:03 +0000
Message-ID: <317397.rc1628471610@nixpkgs.nixlore.dev>
In-Reply-To: <317397.r2100331579@nixpkgs.nixlore.dev>
References: <317397@nixpkgs.nixlore.dev> <317397.r2100331579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317397#discussion_r1628471610
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -19,6 +19,12 @@
>  - `openssh` and `openssh_hpn` are now compiled without Kerberos 5 / GSSAPI support in an effort to reduce the attack surface of the components for the majority of users. Users needing this support can
>    use the new `opensshWithKerberos` and `openssh_hpnWithKerberos` flavors (e.g. `programs.ssh.package = pkgs.openssh_gssapi`).
>  
> +- `nextcloud27` has been removed since it's not maintained anymore by upstream. The latest available version of Nextcloud is now v29 (available as `pkgs.nextcloud29`). The installation logic is as follows:
> +  - If [`services.nextcloud.package`](#opt-services.nextcloud.package) is specified explicitly, this package will be installed (**recommended**).
> +  - If [`system.stateVersion`](#opt-system.stateVersion) is >=24.11, `pkgs.nextcloud29` will be installed by default.

That's wrong. This seems to be the 24.05 release notes copied, but with altered state versions.
