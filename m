From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Tue, 10 Jun 2025 23:14:42 +0000
Message-ID: <412880.rc2138908351@nixpkgs.nixlore.dev>
In-Reply-To: <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev> <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#discussion_r2138908351
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix b/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://crowdsec.net/";
> +    changelog = "https://github.com/${src.owner}/${src.repo}/releases/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/crowdsecurity/cs-firewall-bouncer/releases/tag/v${finalAttrs.version}";
```

don't refer to `src` here since this would break in case someone wants to override `src` with something that doesn't have these attributes (e.g. a local path)
