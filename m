From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.check_interfaces: init at 1.4.4
Date: Mon, 28 Oct 2024 19:40:11 +0000
Message-ID: <349568.rc1819651268@nixpkgs.nixlore.dev>
In-Reply-To: <349568.patch.8cb3e2adf522@nixpkgs.nixlore.dev>
References: <349568@nixpkgs.nixlore.dev> <349568.patch.8cb3e2adf522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349568#discussion_r1819651268
X-GitHub-Login: anthonyroussel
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

I don't really understand why, but the testVersion test does not work and is failing with:

> check_interfaces --version returned a non-zero exit code.
