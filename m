From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Tue, 15 Jul 2025 13:56:09 +0000
Message-ID: <398998.rc2207569541@nixpkgs.nixlore.dev>
In-Reply-To: <398998.patch.1c4d9720dab7@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev> <398998.patch.1c4d9720dab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#discussion_r2207569541
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltachat-tauri/package.nix b/pkgs/by-name/de/deltachat-tauri/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit pname version src;
> +    hash = "sha256-WUk6PoTSHDL/9wZVwDLksfuIBs8hTxjG4aeAMDUaB8o=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-PntpKkF5Z7lXd3zIbuIdI2m9iNmQkFqidTKuOUJT6zs=";

can be updated to 1.60.1

```suggestion
  version = "1.60.1";

  src = fetchFromGitHub {
    owner = "deltachat";
    repo = "deltachat-desktop";
    tag = "v${version}";
    hash = "sha256-WrP4C4zebbRdxy08oQzR3vkO2IBUfsRPnkU1aWqolB4=";
  };

  pnpmDeps = pnpm.fetchDeps {
    inherit pname version src;
    hash = "sha256-PBCmyNmlH88y5s7+8WHcei8SP3Q0lIAAnAQn9uaFxLc=";
  };

  useFetchCargoVendor = true;
  cargoHash = "sha256-3pU8hxUNaP3hlauA1D3yJiwektcILtGcinFgQDaA0L0=";
```

since 1.60.1 the menu bar items texts (i.e. File, Edit etc.) are offset with a left margin of several pixels and i don't know if it's supposed to have icons there or something
