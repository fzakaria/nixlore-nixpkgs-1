From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Fri, 06 Jun 2025 22:54:31 +0000
Message-ID: <412880.rc2133027574@nixpkgs.nixlore.dev>
In-Reply-To: <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev> <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#discussion_r2133027574
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix b/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://crowdsec.net/";
> +    changelog = "https://github.com/${src.owner}/${src.repo}/releases/tag/v${version}";

Yet another trivial nitpick, but it makes semantic sense to me.
```suggestion
    changelog = "https://github.com/${src.owner}/${src.repo}/releases/tag/${src.tag}";
```
