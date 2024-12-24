From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pfetch: 0.6.0 -> 1.7.0
Date: Tue, 24 Dec 2024 07:32:13 +0000
Message-ID: <367570.rc1896492791@nixpkgs.nixlore.dev>
In-Reply-To: <367570.patch.5aab9a0db467@nixpkgs.nixlore.dev>
References: <367570@nixpkgs.nixlore.dev> <367570.patch.5aab9a0db467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367570#discussion_r1896492791
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pf/pfetch/package.nix b/pkgs/by-name/pf/pfetch/package.nix
> @@ -21,12 +21,16 @@ stdenvNoCC.mkDerivation rec {
>      install -Dm755 -t $out/bin pfetch
>    '';

```suggestion
  '';
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
  
  passthru = {
    updateScript = gitUpdater { };
  };

```
