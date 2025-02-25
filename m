From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: init at 0.2.9
Date: Tue, 25 Feb 2025 19:00:37 +0000
Message-ID: <384860.rc1970366100@nixpkgs.nixlore.dev>
In-Reply-To: <384860.rc1970360065@nixpkgs.nixlore.dev>
References: <384860@nixpkgs.nixlore.dev> <384860.rc1970360065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384860#discussion_r1970366100
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json
> +  '';
> +
> +  dontNpmBuild = true;
> +
> +  AUTHORIZED = "1";

The [package.json](https://www.npmjs.com/package/@anthropic-ai/claude-code?activeTab=code) file contains the following:

```json
"scripts": {
    "prepare": "node -e \"if (!process.env.AUTHORIZED) { console.error('ERROR: Direct publishing is not allowed.\\nPlease use the publish-external.sh script to publish this package.'); process.exit(1); }\""
}
```

`buildNpmPackage` runs this during the `installPhase` and adding `AUTHORIZED = "1";` was the simplest/easiest way I found to get things building.
