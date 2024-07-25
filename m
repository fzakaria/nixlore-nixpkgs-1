From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vatprism: init at 0.3.5
Date: Thu, 25 Jul 2024 04:35:08 +0000
Message-ID: <329794.rc1690786240@nixpkgs.nixlore.dev>
In-Reply-To: <329794.patch.532a0e5a1b65@nixpkgs.nixlore.dev>
References: <329794@nixpkgs.nixlore.dev> <329794.patch.532a0e5a1b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329794#discussion_r1690786240
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +      makeWrapper ${jdk}/bin/java $out/bin/${pname} \
> +          --add-flags "-jar $out/vatsim-map-${version}-fat.jar" \
> +          --set JAVA_HOME ${jdk.home} \
> +          --suffix LD_LIBRARY_PATH : ${libPath}
> +      runHook postInstall
> +    '';
> +
> +    meta = with lib; {

```suggestion
    meta = {
```

tracking issue: #292468
