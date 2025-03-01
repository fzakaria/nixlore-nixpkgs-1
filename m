From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keystoneauth-websso: init at 0.2.0
Date: Sat, 01 Mar 2025 17:47:04 +0000
Message-ID: <386101.rc1976464570@nixpkgs.nixlore.dev>
In-Reply-To: <386101.patch.151d97fb5987@nixpkgs.nixlore.dev>
References: <386101@nixpkgs.nixlore.dev> <386101.patch.151d97fb5987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386101#discussion_r1976464570
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keystoneauth-websso/default.nix b/pkgs/development/python-modules/keystoneauth-websso/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  checkPhase = ''
> +    runHook preCheck
> +    runHook postCheck
> +  '';
> +
> +  pythonImportsCheck = [ "keystoneauth_websso" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
remove with lib; as it increases eval times
