From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.check_interfaces: init at 1.4.4
Date: Mon, 28 Oct 2024 21:40:02 +0000
Message-ID: <349568.rc1819801966@nixpkgs.nixlore.dev>
In-Reply-To: <349568.rc1819651268@nixpkgs.nixlore.dev>
References: <349568@nixpkgs.nixlore.dev> <349568.rc1819651268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349568#discussion_r1819801966
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  postInstall = ''
> +    # Remove unnecessary header files
> +    rm --recursive $out/include
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {

Thanks @RincewindsHat! I've updated to v1.4.4.
