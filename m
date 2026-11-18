From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Wed, 18 Nov 2026 20:22:18 +0000
Message-ID: <560397.rc4620257285@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.40d3fb8ef1aa@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.40d3fb8ef1aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r4620257285
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118202218.P7rFbMLDQvox_uRY20xABCJOBrxawE3s6p5qXJBUr74@z>

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -179,65 +273,112 @@ in
> [...]
> +
> +        User = cfg.user;
> +        Group = cfg.group;
> +
> +        StateDirectory = mkIf (cfg.dataDir == "/var/lib/suwayomi-server") "suwayomi-server";
> +        LoadCredential =
> +          mkIf
> +            (cfg.settings.server.authMode == "basic_auth" || cfg.settings.server.authMode == "simple_login")

For "ui_login" to work, this must be `cfg.settings.server.authMode != "none"`
