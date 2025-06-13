From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Fri, 13 Jun 2025 12:38:25 +0000
Message-ID: <412880.rc2145007212@nixpkgs.nixlore.dev>
In-Reply-To: <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev> <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#discussion_r2145007212
X-GitHub-Login: 06kellyjac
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

I went to check upstream and they do have the v prefix too :+1: 

```
./crowdsec-firewall-bouncer --version
version: v0.0.33-cb8b3e3c654499f745ff487eb1c327d7234a533f
BuildDate: 2025-05-20_08:01:34
GoVersion: 1.24.2
Platform: linux
```

If we want to add the commit to the end and at least set build date to the date on the latest commit we can extract that info but it's easier to leave it as-is for now.
https://github.com/NixOS/nixpkgs/blob/3e3afe5174c561dee0df6f2c2b2236990146329f/pkgs/by-name/ve/vexctl/package.nix#L18-L27
