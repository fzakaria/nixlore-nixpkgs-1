From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: refactor
Date: Mon, 05 Feb 2024 06:31:46 +0000
Message-ID: <286380.rc1477722313@nixpkgs.nixlore.dev>
In-Reply-To: <286380.patch.248f6447fdd8@nixpkgs.nixlore.dev>
References: <286380@nixpkgs.nixlore.dev> <286380.patch.248f6447fdd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286380#discussion_r1477722313
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -1,50 +1,63 @@
> [...]
> -    url = "https://github.com/ATLauncher/ATLauncher/releases/download/v${finalAttrs.version}/ATLauncher-${finalAttrs.version}.jar";
> -    hash = "sha256-M8ygN70yizJM6VEffBh/lH/DneKAzQ5UFzc3g51dja0=";
> +  srcs = {
> +    source = (fetchFromGitHub {
> +      owner = "ATLauncher";
> +      repo = "ATLauncher";
> +      rev = "v${version}";
> +      sha256 = "sha256-9jOvElwb3jmO18MZOFqbB/mF75SdKufZvM1oWLKZDII=";

```suggestion
      rev = "v${finalAttrs.version}";
      hash = "sha256-9jOvElwb3jmO18MZOFqbB/mF75SdKufZvM1oWLKZDII=";
```
