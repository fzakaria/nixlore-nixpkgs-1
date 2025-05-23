From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aqualung: init at 2.0
Date: Fri, 23 May 2025 12:05:49 +0000
Message-ID: <410096.rc2104450946@nixpkgs.nixlore.dev>
In-Reply-To: <410096.patch.13bb3e179fbe@nixpkgs.nixlore.dev>
References: <410096@nixpkgs.nixlore.dev> <410096.patch.13bb3e179fbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410096#discussion_r2104450946
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aq/aqualung/package.nix b/pkgs/by-name/aq/aqualung/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +    ++ lib.optional enableAlsa alsa-lib
> +    ++ lib.optional enableJack libjack2
> +    ++ lib.optional enablePulse pulseaudio;
> +  src = fetchFromGitHub {
> +    owner = "jeremyevans";
> +    repo = "aqualung";
> +    rev = "${version}";
> +    sha256 = "sha256-jUz5iOvXJTxsF4EA35RyxBawcen+flULlpZs9p67YsA=";

Use `tag` for tagged releases, and `hash` for forwards compatibility with different hash formats
```suggestion
    tag = version;
    hash = "sha256-jUz5iOvXJTxsF4EA35RyxBawcen+flULlpZs9p67YsA=";
```
