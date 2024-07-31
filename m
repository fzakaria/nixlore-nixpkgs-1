From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghidra-extensions.ret-sync: init at unstable-2024-05-29
Date: Wed, 31 Jul 2024 23:35:21 +0000
Message-ID: <315672.rc1699212965@nixpkgs.nixlore.dev>
In-Reply-To: <315672.patch.b72d4eb3cebf@nixpkgs.nixlore.dev>
References: <315672@nixpkgs.nixlore.dev> <315672.patch.b72d4eb3cebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315672#discussion_r1699212965
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ret-sync/default.nix b/pkgs/tools/security/ghidra/extensions/ret-sync/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    data = ./deps.json;
> +  };
> +  preInstall = ''
> +    correct_version=$(ls dist | grep ${ghidra.version})
> +    mv dist/$correct_version dist/safe.zip
> +    rm dist/ghidra*
> +    mv dist/safe.zip dist/$correct_version
> +    ls dist

Remove debug `ls`
