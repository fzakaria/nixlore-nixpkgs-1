From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Thu, 05 Jun 2025 19:25:46 +0000
Message-ID: <412880.rc2129992357@nixpkgs.nixlore.dev>
In-Reply-To: <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev> <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#discussion_r2129992357
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix b/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-59MWll8v00CF4WA53gjHZSTFc8hpYaHENg9O7LgTCrA=";
> +  };
> +
> +  vendorHash = "sha256-7Jxvg8UEjUxnIz1llvXyI2AefJ31OVdNzhWD/C8wU/Y=";
> +
> +  meta = with lib; {
> +    homepage = "https://crowdsec.net/";
> +    changelog = "https://github.com/crowdsecurity/${src.repo}/releases/tag/v${version}";

For consistency, I think it'd make sense to parameterize both the owner and repo.
`grep`ping Nixpkgs—all existing packages seem to do either both or none.
```suggestion
    changelog = "https://github.com/${src.owner}/${src.repo}/releases/tag/v${version}";
```
