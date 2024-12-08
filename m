From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Sun, 08 Dec 2024 23:46:03 +0000
Message-ID: <357229.rc1875087111@nixpkgs.nixlore.dev>
In-Reply-To: <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1875087111
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanboard/package.nix b/pkgs/by-name/ka/kanboard/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests = lib.optionalAttrs stdenvNoCC.hostPlatform.isLinux {
> +      inherit (nixosTests) kanbaord;

```suggestion
      inherit (nixosTests) kanboard;
```
Wait...almost missed this. I'm surprised OfBorg continues with this error
