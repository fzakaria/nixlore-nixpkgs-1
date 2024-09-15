From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Sun, 15 Sep 2024 11:23:18 +0000
Message-ID: <339533.rc1760025156@nixpkgs.nixlore.dev>
In-Reply-To: <339533@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#discussion_r1760025156
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cato/package.nix b/pkgs/by-name/ca/cato/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    mv usr/bin/* $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Cato";
> +    homepage = "https://www.catonetworks.com/";

The homage URL could be updated to point to the particular product. E.g.

```suggestion
    description = "Cato Client is a lightweight agent that provides secure zero-trust access to resources everywhere";
    homepage = "https://www.catonetworks.com/platform/cato-client/";
```

Probably makes sense to rename the package to `cato-client` as well, for better discoverability and to avoid collision with similarly named projects (e.g. https://www.dutchconnectomelab.nl/CATO/)
