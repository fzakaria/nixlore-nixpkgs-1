From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependabot-cli: init at 1.39.0
Date: Thu, 14 Dec 2023 21:00:57 +0000
Message-ID: <266171.rc1427279357@nixpkgs.nixlore.dev>
In-Reply-To: <266171.patch.7381932087cb@nixpkgs.nixlore.dev>
References: <266171@nixpkgs.nixlore.dev> <266171.patch.7381932087cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266171#discussion_r1427279357
X-GitHub-Login: l0b0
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

Based on [this](https://github.com/dependabot/cli/issues/192#issuecomment-1854157665) I wonder where (if anywhere) it would be appropriate to put the hint to set `networking.firewall.trustedInterfaces = [ "docker0" ];` to use the Dependabot CLI.
