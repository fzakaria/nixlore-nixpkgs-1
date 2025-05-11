From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add home-assistant custom component rct-power
Date: Sun, 11 May 2025 20:50:28 +0000
Message-ID: <405715.rc2083618542@nixpkgs.nixlore.dev>
In-Reply-To: <405715.patch.98e026135c22@nixpkgs.nixlore.dev>
References: <405715@nixpkgs.nixlore.dev> <405715.patch.98e026135c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405715#discussion_r2083618542
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/rct_power/package.nix b/pkgs/servers/home-assistant/custom-components/rct_power/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "weltenwort";
> +    repo = "home-assistant-rct-power-integration";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-wM66MyRhBsMfUr+KlqV4jSuXcnKfW0fkbDAyuU2crsc=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```

This is the correct lingo for python. It is merged into `propagatedBuildInputs`, but this is easier to understand for people who are familiar with python.
