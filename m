From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cobalt: move to by-name and modernize
Date: Fri, 14 Mar 2025 08:12:19 +0000
Message-ID: <389398.rc1995068437@nixpkgs.nixlore.dev>
In-Reply-To: <389398.patch.e8102bc46fc1@nixpkgs.nixlore.dev>
References: <389398@nixpkgs.nixlore.dev> <389398.patch.e8102bc46fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389398#discussion_r1995068437
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cobalt/package.nix b/pkgs/by-name/co/cobalt/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-neOJ3UqRisCcyarRIXfHyl9nAe2Wl9IXVDNwIYEQYys=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-j2xmEoMV7lVhqj4lKWA3QdEDEGUpRlZc4ikZoDQJlB8=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
```
So that it doesn't try to run `cobalt --help` first.
