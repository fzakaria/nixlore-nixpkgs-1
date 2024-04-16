From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Tue, 16 Apr 2024 18:00:30 +0000
Message-ID: <298757.rc1567757217@nixpkgs.nixlore.dev>
In-Reply-To: <298757.patch.1b96b4289ec4@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev> <298757.patch.1b96b4289ec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#discussion_r1567757217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/check_zfs/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_zfs/default.nix
> @@ -13,18 +14,22 @@ stdenv.mkDerivation rec {
> [...]
> +    rev = "refs/tags/${version}";
>      sha256 = "gPLCNt6hp4E94s9/PRgsnBN5XXQQ+s2MGcgRFeknXg4=";
>    };
>  
> -  buildInputs = [ python3 zfs sudo ];
> +  buildInputs = [
> +    python3
> +    sudo

This sudo is useless and will not work.
