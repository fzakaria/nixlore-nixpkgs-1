From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Mon, 01 Apr 2024 08:52:47 +0000
Message-ID: <288895.rc1546127697@nixpkgs.nixlore.dev>
In-Reply-To: <288895.rc1546017153@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.rc1546017153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1546127697
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "rainbowcrack";
> +  version = "1.8-0kali1";
> +
> +  src = fetchFromGitLab {
> +    group = "kalilinux";

ok, i see the issue now

it can be worked around by

```
  unpackPhase = ''
    ${pkgs.unzip}/bin/unzip $src || true
  '';

```

but I will leave it up to you if you want to continue to use kali repo
