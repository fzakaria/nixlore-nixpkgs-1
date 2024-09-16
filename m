From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Mon, 16 Sep 2024 20:46:00 +0000
Message-ID: <337212.rc1761942754@nixpkgs.nixlore.dev>
In-Reply-To: <337212.patch.3d0e3156eafb@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.patch.3d0e3156eafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1761942754
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix b/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  versionCheckProgramArg = "-version";
> +
> +  passthru = {
> +    tests = {
> +      inherit (nixosTests) amazon-cloudwatch-agent;
> +    };

https://logs.ofborg.org/?key=nixos/nixpkgs.337212&attempt_id=508109b5-3eb8-4236-a9c3-64df2999de37

OfBorg complaining that it shouldn't evaluate the NixOS tests on Darwin. Should exclude this.

Example:

https://github.com/NixOS/nixpkgs/blob/dcf47c5d3754abbd390aabe21ed9aaec31ea1433/pkgs/by-name/te/telegraf/package.nix#L37-L39
