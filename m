From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependabot-cli: init at 1.39.0
Date: Thu, 14 Dec 2023 21:12:33 +0000
Message-ID: <266171.rc1427290335@nixpkgs.nixlore.dev>
In-Reply-To: <266171.rc1427279357@nixpkgs.nixlore.dev>
References: <266171@nixpkgs.nixlore.dev> <266171.rc1427279357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266171#discussion_r1427290335
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dependabot-cli/package.nix b/pkgs/by-name/de/dependabot-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  passthru.tests.version = testers.testVersion {
> +    package = dependabot-cli;
> +    command = "dependabot --version";
> +  };
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/dependabot/cli/releases/tag/v${version}";
> +    description = "A tool for testing and debugging Dependabot update jobs";

Comments in the package definition will certainly get overlooked. A `programs.dependabot-cli` module might help.
