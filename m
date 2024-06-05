From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puppet: init at 8.6.0
Date: Wed, 05 Jun 2024 14:54:29 +0000
Message-ID: <310152.rc1627944501@nixpkgs.nixlore.dev>
In-Reply-To: <310152.patch.ff4bdaf0ffc2@nixpkgs.nixlore.dev>
References: <310152@nixpkgs.nixlore.dev> <310152.patch.ff4bdaf0ffc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310152#discussion_r1627944501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/puppet/package.nix b/pkgs/by-name/pu/puppet/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +bundlerApp {
> +  pname = "puppet";
> +  gemdir = ./.;
> +  exes = [ "puppet" ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion {

We probably need to set HOME to a writable directory to fix the build.

```
puppet --version returned a non-zero exit code.
Error: Could not initialize global default settings: Permission denied @ dir_s_mkdir - /homeless-shelter
error: builder for '/nix/store/rcd9dn8m8450a1q825k6an6imsqjf79c-puppet-8.6.0-test-version.drv' failed with exit code 1;
```
