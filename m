From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stirling-pdf: fix external dependencies and service permissions
Date: Fri, 17 Jan 2025 15:27:18 +0000
Message-ID: <374225.rc1920357066@nixpkgs.nixlore.dev>
In-Reply-To: <374225.rc1920158013@nixpkgs.nixlore.dev>
References: <374225@nixpkgs.nixlore.dev> <374225.rc1920158013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374225#discussion_r1920357066
X-GitHub-Login: DCsunset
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

My original thought was to relax the restriction to allow permissions possibly used by Stirling-PDF in future as it keeps adding new features to avoid updating the module frequently.

But from a security's perspective, it makes sense to allow only the currently used functionality. So I'll take your advice.
