From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buckle: init at 1.1.0
Date: Sat, 06 Apr 2024 14:52:07 +0000
Message-ID: <302007.rc1554623771@nixpkgs.nixlore.dev>
In-Reply-To: <302007.rc1554623387@nixpkgs.nixlore.dev>
References: <302007@nixpkgs.nixlore.dev> <302007.rc1554623387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302007#discussion_r1554623771
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buckle/package.nix b/pkgs/by-name/bu/buckle/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  checkFlags = [
> +    # Both tests access the network.
> +    "--skip=test_buck2_latest"
> +    "--skip=test_buck2_specific_version"
> +  ];
> +
> +  meta = with lib; {
> +    description = " A buck2 launcher ";

Also recommend to add a `longDescription` as the description is too short. Something like:

```nix
longDescription = ''
  Buckle is a launcher for [Buck2](https://buck2.build). It manages
  Buck2 on a per-project basis. This enables a project or team to do
  seamless upgrades of their build system tooling. It is designed to
  be minimally intrusive. Buckle only manages fetching Buck2 and
  enforcing the prelude is upgraded in sync.
'';
```
