From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpi-agent: init at 1.11
Date: Fri, 20 Dec 2024 08:21:48 +0000
Message-ID: <361746.rc1893618494@nixpkgs.nixlore.dev>
In-Reply-To: <361746.patch.0cf1b130260d@nixpkgs.nixlore.dev>
References: <361746@nixpkgs.nixlore.dev> <361746.patch.0cf1b130260d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361746#discussion_r1893618494
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glpi-agent/package.nix b/pkgs/by-name/gl/glpi-agent/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://glpi-project.org/";
> +    description = "GLPI unified Agent for UNIX, Linux, Windows and MacOSX";
> +    changelog = "https://github.com/glpi-project/glpi-agent/releases/tag/${version}";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ liberodark ];
> +    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];

```suggestion
    badPlatforms = [
      # <Insert a comment about why it is broken on darwin>
      lib.systems.inspect.patterns.isDarwin
    ];
```
