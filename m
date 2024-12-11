From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Enable NixOS cross-compiling from aarch64-linux to x86_64-linux and vice versa
Date: Wed, 11 Dec 2024 20:05:32 +0000
Message-ID: <363935.rc1880844313@nixpkgs.nixlore.dev>
In-Reply-To: <363935.patch.b4e4ffa5751c@nixpkgs.nixlore.dev>
References: <363935@nixpkgs.nixlore.dev> <363935.patch.b4e4ffa5751c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363935#discussion_r1880844313
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -86,6 +91,7 @@
>        ];
>        substitutions = {
>          inherit (rust.envVars) rustTargetPlatformSpec setEnv;
> +        pythonInterpreter = builtins.elemAt (builtins.match "([0-9]+\.[0-9]+)\.*" python3.version) 0;

```suggestion
        pythonInterpreter = lib.versions.majorMinor pythonOnBuildForHost.version;
```
