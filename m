From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Re-add grab-site with updates to dependencies for python 3.12
Date: Sat, 22 Jun 2024 08:20:33 +0000
Message-ID: <321601.rc1649600509@nixpkgs.nixlore.dev>
In-Reply-To: <321601.patch.f1d601d3d426@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev> <321601.patch.f1d601d3d426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601#discussion_r1649600509
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/grab-site/default.nix b/pkgs/tools/backup/grab-site/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    bash ./tests/offline-tests
> +  '';
> +
> +  meta = with lib; {
> +    description = "Crawler for web archiving with WARC output";
> +    homepage = "https://github.com/ArchiveTeam/grab-site";
> +    license = licenses.mit;
> +    platforms = platforms.all;

platforms is not necessary for buildPythonApplication, unless it differs from python3.platforms
