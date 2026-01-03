From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Sat, 03 Jan 2026 12:01:10 +0000
Message-ID: <399463.rc2658886015@nixpkgs.nixlore.dev>
In-Reply-To: <399463.rc2658680196@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.rc2658680196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r2658886015
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkmk-agent/package.nix b/pkgs/by-name/ch/checkmk-agent/package.nix
> @@ -0,0 +1,233 @@
> [...]
> +  systemd, # section_systemd + section_timesyncd
> +  procps, # section_ps and mkjob
> +  util-linux, # section_df and check_mk_caching_agent (flock)
> +  gnugrep, # section_mem and many others
> +  perl, # section_fileinfo
> +  coreutils, # everything
> +  findutils, # postfix among others
> +  iproute2, # section_lnx_if and section_tcp

Could you please explain why stripping comments for the requirements of each dependency is recommended here? Like some of the previous suggestions this seems to make the code look clean but removes the direct relationship between cmk check (section) and dependency.
