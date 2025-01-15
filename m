From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Wed, 15 Jan 2025 20:22:20 +0000
Message-ID: <367496.rc1917286211@nixpkgs.nixlore.dev>
In-Reply-To: <367496.patch.36a3c6c11df8@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev> <367496.patch.36a3c6c11df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#discussion_r1917286211
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -503,9 +507,8 @@ in
>        };
>        enableStrictShellChecks = true;
>        script = ''
> -        ./paperless-manage document_exporter ${cfg.exporter.directory} ${lib.cli.toGNUCommandLineShell {} cfg.exporter.settings}
> +        paperless-manage document_exporter ${cfg.exporter.directory} ${lib.cli.toGNUCommandLineShell {} cfg.exporter.settings}

`paperless-manage` is not in PATH of the script.
