From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gemini-cli-nightly: init at 0.1.9-unstable-2025-07-08
Date: Tue, 08 Jul 2025 15:15:37 +0000
Message-ID: <423498.rc2192807707@nixpkgs.nixlore.dev>
In-Reply-To: <423498.patch.8b5ecc954604@nixpkgs.nixlore.dev>
References: <423498@nixpkgs.nixlore.dev> <423498.patch.8b5ecc954604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423498#discussion_r2192807707
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli-nightly/package.nix b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    inherit (finalAttrs) src;
> +    hash = "sha256-yoUAOo8OwUWG0gyI5AdwfRFzSZvSCd3HYzzpJRvdbiM=";
> +  };
> +
> +  postPatch = ''
> +    sed -i 's/"version": "0.1.5"/"version": "${finalAttrs.version}"/' package.json
> +    sed -i 's/"version": "0.1.5"/"version": "${finalAttrs.version}"/' packages/cli/package.json
> +    sed -i 's/"version": "0.1.5"/"version": "${finalAttrs.version}"/' packages/core/package.json

You can use a `for` loop
```suggestion
    for file in {,packages/cli,packages/core}package.json; do
      sed -i 's/"version": "0.1.5"/"version": "${finalAttrs.version}"/' $file
    done
```
or with pure Bash functions (preferred):
```suggestion
    for file in {,packages/cli,packages/core}package.json; do
      substituteInPlace $file --replace-fail '"version": "0.1.5"' "version": "${finalAttrs.version}"'
    done
```
