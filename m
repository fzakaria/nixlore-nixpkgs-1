From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add withLogTrace option
Date: Thu, 23 Nov 2023 09:43:57 +0000
Message-ID: <262952.rc1403135897@nixpkgs.nixlore.dev>
In-Reply-To: <262952.rc1398612168@nixpkgs.nixlore.dev>
References: <262952@nixpkgs.nixlore.dev> <262952.rc1398612168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262952#discussion_r1403135897
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -142,6 +142,7 @@
>  , docbook_xsl
>  , docbook_xml_dtd_42
>  , docbook_xml_dtd_45
> +, withLogTrace ? false

This causes `LOG_TRACE` to be defined, which then definess `log_trace*` functions actually doing logging.

I assume some of these are quite heavy perf-wise, so they're not compiled in by default.
