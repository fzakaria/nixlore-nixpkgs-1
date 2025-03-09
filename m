From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Sun, 09 Mar 2025 12:45:19 +0000
Message-ID: <386878.rc1986313950@nixpkgs.nixlore.dev>
In-Reply-To: <386878.patch.e803cf377ae7@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.patch.e803cf377ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1986313950
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> @@ -0,0 +1,261 @@
> [...]
> +        message = ''You must set services.openbao.storagePath only when using the "file" or "raft" backend'';
> +      }
> +    ];
> +
> +    users.users.openbao = {
> +      name = "openbao";
> +      group = "openbao";
> +      uid = config.ids.uids.openbao;

We don't need to specify `uid` here, nixos will allocate a free uid on the first creation of this user on a system. Or is there a need of this uid to be stable across multiple systems?
