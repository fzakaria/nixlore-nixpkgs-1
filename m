From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-lsp: init at 0.1.0
Date: Wed, 25 Jun 2025 21:50:11 +0000
Message-ID: <420044.rc2167697974@nixpkgs.nixlore.dev>
In-Reply-To: <420044.patch.d6e9e4dd51e7@nixpkgs.nixlore.dev>
References: <420044@nixpkgs.nixlore.dev> <420044.patch.d6e9e4dd51e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420044#discussion_r2167697974
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-lsp/package.nix b/pkgs/by-name/sy/systemd-lsp/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "JFryy";
> +    repo = "systemd-lsp";
> +    rev = "9834de8b338796755e5d3bd0dede5075c11662b9";
> +    sha256 = "sha256-xKVmpjcKAvoyBUd7W5sl72YiPtj/7U315IkbCz0njHw=";
> +  };
> +
> +  cargoHash = "sha256-bYksgHTXomeEJuSk800+/PYXzMvrixSjfPnoqxStWAA=";

```suggestion
  cargoHash = "sha256-bYksgHTXomeEJuSk800+/PYXzMvrixSjfPnoqxStWAA=";
  
  passthru = {
    updateScript = nix-update-script {
      extraArgs = [ "--version=branch" ];
    };
  };
```
