From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Sun, 07 Jul 2024 07:30:40 +0000
Message-ID: <322573.rc1667627678@nixpkgs.nixlore.dev>
In-Reply-To: <322573.patch.5c5b65579976@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.patch.5c5b65579976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1667627678
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    substituteInPlace $out/bin/wrangler --replace-warn WRANGLER_PATH $out
> +  '';
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "Command-line interface for all things Cloudflare Workers";
> +    homepage = "https://github.com/cloudflare/workers-sdk#readme";
> +    license = "MIT OR Apache-2.0";

```suggestion
    license = with lib.licenses; [ mit apsl20 ];
```
