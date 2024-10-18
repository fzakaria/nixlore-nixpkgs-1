From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.check_interfaces: init at 1.4.4
Date: Fri, 18 Oct 2024 23:00:17 +0000
Message-ID: <349568.rc1807081233@nixpkgs.nixlore.dev>
In-Reply-To: <349568.patch.8cb3e2adf522@nixpkgs.nixlore.dev>
References: <349568@nixpkgs.nixlore.dev> <349568.patch.8cb3e2adf522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349568#discussion_r1807081233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = check_interfaces;
> +      # Program returns status code 3
> +      command = "check_interfaces --help || true";

which makes this check kinda redundant
