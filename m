From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cratedb: init at 5.9.5
Date: Sun, 08 Dec 2024 02:07:16 +0000
Message-ID: <359693.rc1874597099@nixpkgs.nixlore.dev>
In-Reply-To: <359693.patch.25f974d9929c@nixpkgs.nixlore.dev>
References: <359693@nixpkgs.nixlore.dev> <359693.patch.25f974d9929c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359693#discussion_r1874597099
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cratedb/package.nix b/pkgs/by-name/cr/cratedb/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      the whole cluster.
> +    '';
> +    homepage = "https://cratedb.com/database";
> +    changelog = "https://cratedb.com/docs/crate/reference/en/latest/appendices/release-notes/${version}.html";
> +    license = with lib.licenses; [ asl20 ];
> +    maintainers = with lib.maintainers; [ pluiedev ];
> +    inherit (jdk.meta) platforms;
> +    mainProgram = "crate";

```suggestion
    mainProgram = "crate";
    broken = stdenv.hostPlatform.isDarwin;
```
Even the maven deps fail on Darwin so...
