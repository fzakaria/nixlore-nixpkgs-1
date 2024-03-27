From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duplicity: 0.8.23 -> 2.2.3
Date: Wed, 27 Mar 2024 14:26:34 +0000
Message-ID: <299405.rc1541222174@nixpkgs.nixlore.dev>
In-Reply-To: <299405.rc1540570421@nixpkgs.nixlore.dev>
References: <299405@nixpkgs.nixlore.dev> <299405.rc1540570421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299405#discussion_r1541222174
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
> @@ -80,51 +82,50 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -  #
> -  # > OSError: out of pty devices
> -  doCheck = !stdenv.isDarwin;
> +  doCheck = true;
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = self;

If you keep "duplicity --version | grep ${version}" in preCheck, it'll work either way (no matter how/what gets overridden).
