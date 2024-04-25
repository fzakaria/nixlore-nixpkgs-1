From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commafeed: init at 4.3.3
Date: Thu, 25 Apr 2024 19:52:39 +0000
Message-ID: <304257.rc1580049397@nixpkgs.nixlore.dev>
In-Reply-To: <304257.patch.3a0fa1e7aab9@nixpkgs.nixlore.dev>
References: <304257@nixpkgs.nixlore.dev> <304257.patch.3a0fa1e7aab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304257#discussion_r1580049397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commafeed/package.nix b/pkgs/by-name/co/commafeed/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    ''
> +      git.branch = none
> +      git.build.time = 1970-01-01T00:00:00+0000
> +      git.build.version = ${common.version}
> +      git.commit.id = none
> +      git.commit.id.abbrev = none
> +    ''
> +  );

```suggestion
  gitProperties = writeText "git.properties" ''
    git.branch = none
    git.build.time = 1970-01-01T00:00:00+0000
    git.build.version = ${common.version}
    git.commit.id = none
    git.commit.id.abbrev = none
  '';
```
