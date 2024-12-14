From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cloudinit: Enable cross compiling for cloudinit
Date: Sat, 14 Dec 2024 11:38:53 +0000
Message-ID: <364509.rc1885040020@nixpkgs.nixlore.dev>
In-Reply-To: <364509.patch.f2c8f9eb657b@nixpkgs.nixlore.dev>
References: <364509@nixpkgs.nixlore.dev> <364509.patch.f2c8f9eb657b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364509#discussion_r1885040020
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -86,6 +91,7 @@
>        ];
>        substitutions = {
>          inherit (rust.envVars) rustTargetPlatformSpec setEnv;
> +        pythonInterpreter = lib.versions.majorMinor pythonOnBuildForHost.version;

Pretty sure this is the wrong way since we build python packages for multiple python versions.
Make sure to build for multiple python versions. See also https://github.com/NixOS/nixpkgs/pull/279145
