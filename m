From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cross-seed: add 'useGenConfigDefaults'
Date: Mon, 14 Apr 2025 08:59:43 +0000
Message-ID: <398420.rc2041715429@nixpkgs.nixlore.dev>
In-Reply-To: <398420.rc2041232423@nixpkgs.nixlore.dev>
References: <398420@nixpkgs.nixlore.dev> <398420.rc2041232423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398420#discussion_r2041715429
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/cross-seed.nix b/nixos/modules/services/torrent/cross-seed.nix
> @@ -138,9 +170,11 @@ in
> [...]
>              const settings_json = "${jsonSettingsFile}";
> -            let loaded_settings = JSON.parse(fs.readFileSync(settings_json, "utf8"));
> +            let loaded_settings = {};
> +            ${genConfigSegment}
> +            Object.assign(loaded_settings, JSON.parse(fs.readFileSync(settings_json, "utf8")));
>              ${secretSettingsSegment}
> -            module.exports = loaded_settings;
> +            module.exports = settings;

Oops, I'd renamed it, then decided to not rename it and forgot that line. Thanks
