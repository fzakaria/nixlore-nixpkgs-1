From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alertmanager-gotify-bridge: init at 2.3.2
Date: Sat, 15 Feb 2025 20:32:13 +0000
Message-ID: <378055.rc1957186484@nixpkgs.nixlore.dev>
In-Reply-To: <378055.patch.6ff535311243@nixpkgs.nixlore.dev>
References: <378055@nixpkgs.nixlore.dev> <378055.patch.6ff535311243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378055#discussion_r1957186484
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix b/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "DRuggeri";
> +    repo = "alertmanager_gotify_bridge";
> +    tag = "v${version}";
> +    hash = "sha256-jG4SC+go6ZxdV1RtLJjZdL4I8jLayY5JKK8mlMDD2pE=";
> +  };
> +
> +  vendorHash = "sha256-EjsfY8Ys0Fd99sx7OsZ2jcstdVloqDQQj5xfoIVSX9E=";
> +

```suggestion

  ldflags = [
    "-s"
    "-w"
    "-X main.Version=${version}"
  ];

  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgram = "${placeholder "out"}/bin/alertmanager_gotify_bridge";
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

```
