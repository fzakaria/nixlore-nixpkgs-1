From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gssg: init at 0-unstable-2024-11-23
Date: Fri, 10 Jan 2025 07:31:20 +0000
Message-ID: <358312.rc1909937500@nixpkgs.nixlore.dev>
In-Reply-To: <358312.patch.bb9fc9fba944@nixpkgs.nixlore.dev>
References: <358312@nixpkgs.nixlore.dev> <358312.patch.bb9fc9fba944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358312#discussion_r1909937500
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gssg/package.nix b/pkgs/by-name/gs/gssg/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  vendorHash = "sha256-NxfZbwKo8SY0XfWivQ42cNqIbJQ1EBsxPFr70ZU9G6E=";
> +
> +  ldFlags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {

```suggestion
  ];

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
  
  passthru = {
    updateScript = unstableGitUpdater { };
  };

  meta = {
```
