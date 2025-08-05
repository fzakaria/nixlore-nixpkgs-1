From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastf1: init at 3.6.0
Date: Tue, 05 Aug 2025 21:38:38 +0000
Message-ID: <418309.rc2255401945@nixpkgs.nixlore.dev>
In-Reply-To: <418309.patch.f04dd1871e5d@nixpkgs.nixlore.dev>
References: <418309@nixpkgs.nixlore.dev> <418309.patch.f04dd1871e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418309#discussion_r2255401945
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastf1/default.nix b/pkgs/development/python-modules/fastf1/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/theOehrly/Fast-F1/releases/tag/v${version}";
> +    description = "Python package for accessing and analyzing Formula 1 results, schedules, timing data and telemetry";
> +    homepage = "https://github.com/theOehrly/Fast-F1";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ vaisriv ];
> +  };

Lets avoid the usage of `with lib` (we often ask to reduce their usage to single expression).
```suggestion
  meta = {
    changelog = "https://github.com/theOehrly/Fast-F1/releases/tag/v${version}";
    description = "Python package for accessing and analyzing Formula 1 results, schedules, timing data and telemetry";
    homepage = "https://github.com/theOehrly/Fast-F1";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ vaisriv ];
  };
```
