From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchPypiLegacy: pass NETRC via impureEnvVars if inPureEval
Date: Tue, 13 Aug 2024 13:45:51 +0000
Message-ID: <334059.rc1715322548@nixpkgs.nixlore.dev>
In-Reply-To: <334059.patch.482a26382fc8@nixpkgs.nixlore.dev>
References: <334059@nixpkgs.nixlore.dev> <334059.patch.482a26382fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334059#discussion_r1715322548
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpypilegacy/default.nix b/pkgs/build-support/fetchpypilegacy/default.nix
> @@ -18,28 +33,31 @@
> [...]
> +    {
> +      nativeBuildInputs = [ python3 ];
> +      inherit impureEnvVars;
> +      outputHashMode = "flat";
> +      # if hash is empty select a default algo to let nix propose the actual hash.
> +      outputHashAlgo = if hash == "" then "sha256" else null;
> +      outputHash = hash;
> +      NETRC = netrc_file;

Curiosity: is env.NETRC better here?
