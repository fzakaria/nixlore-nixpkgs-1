From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Recyclarr: build from source
Date: Mon, 12 Aug 2024 02:42:50 +0000
Message-ID: <334009.rc1713124833@nixpkgs.nixlore.dev>
In-Reply-To: <334009.patch.aaba7b83709e@nixpkgs.nixlore.dev>
References: <334009@nixpkgs.nixlore.dev> <334009.patch.aaba7b83709e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334009#discussion_r1713124833
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    <configuration>
> +      <packageSources>
> +        <add key="nuget.org" value="https://api.nuget.org/v3/index.json" />
> +      </packageSources>
> +    </configuration>
> +  '';
> +in
> +buildDotnetModule (finalAttrs: rec {

```suggestion
buildDotnetModule (finalAttrs: {
```

I'd say we can use `finalAttrs.version` in the usages below without much issue
