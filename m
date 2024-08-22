From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.dbus: init at 0.10.0
Date: Thu, 22 Aug 2024 09:36:55 +0000
Message-ID: <333053.rc1726712744@nixpkgs.nixlore.dev>
In-Reply-To: <333053.patch.0aeeca6ba2bc@nixpkgs.nixlore.dev>
References: <333053@nixpkgs.nixlore.dev> <333053.patch.0aeeca6ba2bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333053#discussion_r1726712744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/dbus.nix b/pkgs/shells/nushell/plugins/dbus.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-Bb55IO/qkQRVkPPyS0iYxYUw6qxhWMuaLj9oxK+I1fk=";
> +  };
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  cargoHash = "sha256-XmERSV2ihl2eS3PcT9hrP0PpTKiRic0Yz2UQyN+fqU8=";
> +
> +  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];

```suggestion
  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];

```
