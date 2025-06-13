From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Fri, 13 Jun 2025 19:23:22 +0000
Message-ID: <412880.rc2145923205@nixpkgs.nixlore.dev>
In-Reply-To: <412880.rc2145007212@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev> <412880.rc2145007212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#discussion_r2145923205
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix b/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-4fxxAW2sXGNxjsc75fd499ciuN8tjGqlpRIaHYUXwQ0=";
> +  };
> +
> +  vendorHash = "sha256-Bhp6Z2UlCJ32vdc3uINCGleZFP2WeUn/XK+Q29szUzQ=";
> +
> +  ldflags = [
> +    "-X github.com/crowdsecurity/go-cs-lib/version.Version=v${finalAttrs.version}"

Should we decide to do this, I did [post a patch][1] implementing it upthread. I was uncertain if getting the most out of `versionCheckHook` and including the commit hash would be worth the extra complexity.

[1]: https://github.com/NixOS/nixpkgs/pull/412880#issuecomment-2958284443
