From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stirling-pdf: fix external dependencies and service permissions
Date: Fri, 17 Jan 2025 13:01:05 +0000
Message-ID: <374225.rc1920158013@nixpkgs.nixlore.dev>
In-Reply-To: <374225.patch.8acf8946722c@nixpkgs.nixlore.dev>
References: <374225@nixpkgs.nixlore.dev> <374225.patch.8acf8946722c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374225#discussion_r1920158013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -100,10 +107,6 @@ in
>          ];
>          RestrictNamespaces = true;
>          RestrictRealtime = true;
> -        SystemCallArchitectures = "native";
> -        SystemCallFilter = [
> -          "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @resources @clock @setuid @chown"

and this. Why not allow the extra required syscalls?
