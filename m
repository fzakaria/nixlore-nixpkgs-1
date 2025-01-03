From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rundeck: init at 5.8.0
Date: Fri, 03 Jan 2025 13:32:05 +0000
Message-ID: <357533.rc1901788599@nixpkgs.nixlore.dev>
In-Reply-To: <357533.patch.1766e85bdee0@nixpkgs.nixlore.dev>
References: <357533@nixpkgs.nixlore.dev> <357533.patch.1766e85bdee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357533#discussion_r1901788599
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rundeck/package.nix b/pkgs/by-name/ru/rundeck/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "rundeck";
> +  version = "5.7.0-20241021";
> +
> +  src = fetchurl {
> +    url = "https://packagecloud.io/pagerduty/rundeck/packages/java/org.rundeck/rundeck-${version}.war/artifacts/rundeck-${version}.war/download?distro_version_id=167";

```suggestion
    url = "https://packagecloud.io/pagerduty/rundeck/packages/java/org.rundeck/rundeck-${finalAttrs.version}.war/artifacts/rundeck-${finalAttrs.version}.war/download?distro_version_id=167";
```
