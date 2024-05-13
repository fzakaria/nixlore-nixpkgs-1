From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wazuh-agent: init at 4.7.3
Date: Mon, 13 May 2024 02:02:48 +0000
Message-ID: <309573.rc1597792283@nixpkgs.nixlore.dev>
In-Reply-To: <309573.patch.ef6fc99dfcfb@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev> <309573.patch.ef6fc99dfcfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573#discussion_r1597792283
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/wazuh/generate-agent-config.nix b/nixos/modules/services/security/wazuh/generate-agent-config.nix
> @@ -0,0 +1,169 @@
> +{ cfg, pkgs }:
> +pkgs.writeText "ossec.conf" ''

This file is pretty big and it would hard to keep it in sync with the upstream.
I suggest to use the upstream file and `substitute` a few values.
