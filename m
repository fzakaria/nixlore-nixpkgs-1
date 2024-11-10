From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pg-semver: init at 0.40.0
Date: Sun, 10 Nov 2024 16:36:02 +0000
Message-ID: <341014.rc1835735703@nixpkgs.nixlore.dev>
In-Reply-To: <341014.patch.60533972eca4@nixpkgs.nixlore.dev>
References: <341014@nixpkgs.nixlore.dev> <341014.patch.60533972eca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341014#discussion_r1835735703
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg-semver.nix b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Semantic version data type for PostgreSQL";
> +    homepage = "https://github.com/theory/pg-semver";
> +    changelog = "https://github.com/theory/pg-semver/blob/main/Changes";
> +    maintainers = with maintainers; [ grgi ];
> +    platforms = postgresql.meta.platforms;
> +    license = licenses.postgresql;

```suggestion
  meta = {
    description = "Semantic version data type for PostgreSQL";
    homepage = "https://github.com/theory/pg-semver";
    changelog = "https://github.com/theory/pg-semver/blob/main/Changes";
    maintainers = with lib.maintainers; [ grgi ];
    platforms = postgresql.meta.platforms;
    license = lib.licenses.postgresql;
```
