From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomanagedocker: 1.4 -> 1.5
Date: Wed, 15 Jan 2025 06:50:59 +0000
Message-ID: <367842.rc1916023825@nixpkgs.nixlore.dev>
In-Reply-To: <367842.patch.74f9eb59cc0f@nixpkgs.nixlore.dev>
References: <367842@nixpkgs.nixlore.dev> <367842.patch.74f9eb59cc0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367842#discussion_r1916023825
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomanagedocker/package.nix b/pkgs/by-name/go/gomanagedocker/package.nix
> @@ -17,20 +21,40 @@ buildGoModule {
> [...]
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  # Mocking of docker and podman containers fails
> +  doCheck = false;

```suggestion
  # Mocking of docker and podman containers fails
  doCheck = false;
 
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;

```
I would suggest to follow this order which is closer to what happens during the build.
