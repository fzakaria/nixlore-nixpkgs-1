From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldproxy: init at 0.31.4
Date: Sun, 07 Apr 2024 04:07:52 +0000
Message-ID: <301890.rc1554811437@nixpkgs.nixlore.dev>
In-Reply-To: <301890.patch.0cd4466c2521@nixpkgs.nixlore.dev>
References: <301890@nixpkgs.nixlore.dev> <301890.patch.0cd4466c2521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301890#discussion_r1554811437
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldproxy/package.nix b/pkgs/by-name/ld/ldproxy/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  # The source of this tools actually comes from the set of tools located in the `esp-rs:embuild` repository
> +  # cf: https://github.com/esp-rs/embuild
> +  src = fetchFromGitHub {
> +    owner = "esp-rs";
> +    repo = "embuild";
> +    rev = "v${version}";
> +    sha256 = "sha256-CPMcFzfP/l1g04sBLWj2pY76F94mNsr1RGom1sfY23I=";

Nowadays `hash` is preferred:

```suggestion
    hash = "sha256-CPMcFzfP/l1g04sBLWj2pY76F94mNsr1RGom1sfY23I=";
```
