From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/suwayomi-server: init at 0.7.0
Date: Fri, 19 Jan 2024 00:08:56 +0000
Message-ID: <281871.rc1458115011@nixpkgs.nixlore.dev>
In-Reply-To: <281871.patch.279057b7791a@nixpkgs.nixlore.dev>
References: <281871@nixpkgs.nixlore.dev> <281871.patch.279057b7791a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281871#discussion_r1458115011
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-server/package.nix b/pkgs/by-name/su/suwayomi-server/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    makeWrapper ${jdk}/bin/java $out/bin/tachidesk-server \
> +      --add-flags "-Dsuwayomi.tachidesk.config.server.initialOpenInBrowserEnabled=false -jar $src"
> +
> +    runHook postBuild
> +  '';
> +
> +  passthru.tests = {
> +    suwayomi-server = nixosTests.suwayomi-server;

I think this needs to be updated now that it's not pointing at a single test anymore.

```suggestion
    suwayomi-server-with-auth = nixosTests.suwayomi-server.with-auth;
    suwayomi-server-without-auth = nixosTests.suwayomi-server.without-auth;
```
