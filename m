From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: fix crashing when settings.json or state.json are read-only
Date: Thu, 26 Dec 2024 06:45:20 +0000
Message-ID: <368221.rc1897682773@nixpkgs.nixlore.dev>
In-Reply-To: <368221.patch.8295429b780b@nixpkgs.nixlore.dev>
References: <368221@nixpkgs.nixlore.dev> <368221.patch.8295429b780b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368221#discussion_r1897682773
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/fix_read_only_settings.patch b/pkgs/by-name/ve/vesktop/fix_read_only_settings.patch
> @@ -0,0 +1,17 @@
> [...]
> +     const store = new SettingsStore(settings);
> +     store.addGlobalChangeListener(o => {
> +-        mkdirSync(dirname(file), { recursive: true });
> +-        writeFileSync(file, JSON.stringify(o, null, 4));
> ++        try {
> ++            mkdirSync(dirname(file), { recursive: true });
> ++            writeFileSync(file, JSON.stringify(o, null, 4));
> ++        } catch {}

I don't *normally* like try-catches that silently fail, but let's be real here - no end user will ever see logs anyway
