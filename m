From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Sun, 15 Sep 2024 15:08:54 +0000
Message-ID: <341856.rc1760070555@nixpkgs.nixlore.dev>
In-Reply-To: <341856.patch.026662eb8e2f@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.patch.026662eb8e2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760070555
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    mkdir -p $out
> +    mv usr/* opt $out/
> +    substituteInPlace $out/bin/muse-sounds-manager --replace-fail /opt/ $out/opt/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Nit:

```suggestion
  meta = {
```
