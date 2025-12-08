From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Mon, 08 Dec 2025 19:59:50 +0000
Message-ID: <406725.rc2599951260@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2599951260
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    # cgo build dependencies go here
> +    # https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#envcgo_enabled-var-go-cgo_enabled
> +    # libxml2 2.14.[0-4] breaks daemon
> +    libxml2_13

Funny, with libxml2 being an original blocker when this PR was started, it looks like upstream has sense replaced it xsltproc instead in release v4.2.1 (with the current release now also being v4.2.2).


- https://github.com/NordSecurity/nordvpn-linux/compare/4.2.0...4.2.1
- https://github.com/NordSecurity/nordvpn-linux/pull/1158
- https://github.com/NordSecurity/nordvpn-linux/releases/tag/4.2.2
