From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-upgrade: init at 1.22.2
Date: Wed, 08 Jan 2025 12:08:18 +0000
Message-ID: <358407.rc1907085106@nixpkgs.nixlore.dev>
In-Reply-To: <358407.patch.5bce789587fe@nixpkgs.nixlore.dev>
References: <358407@nixpkgs.nixlore.dev> <358407.patch.5bce789587fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358407#discussion_r1907085106
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dj/django-upgrade/package.nix b/pkgs/by-name/dj/django-upgrade/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  pythonImportsCheck = [ "django_upgrade" ];
> +
> +  meta = {
> +    description = "Automatically upgrade your Django projects";
> +    homepage = "https://github.com/adamchainz/django-upgrade";
> +    changelog = "https://github.com/adamchainz/django-upgrade/blob/${src.tag}/CHANGELOG.rst";

```suggestion
    changelog = "https://github.com/adamchainz/django-upgrade/blob/${version}/CHANGELOG.rst";
```
It's better not to rely on `src` attributes.
