From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcsmanager: init at 10.7.1; mcsmanager-zip-tools: init at 1.0; mcsmanager-pty: init at 1.5.1
Date: Tue, 05 Aug 2025 12:05:10 +0000
Message-ID: <421595.rc2254144615@nixpkgs.nixlore.dev>
In-Reply-To: <421595.patch.e29caa79d221@nixpkgs.nixlore.dev>
References: <421595@nixpkgs.nixlore.dev> <421595.patch.e29caa79d221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421595#discussion_r2254144615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcsmanager/package.nix b/pkgs/by-name/mc/mcsmanager/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +      # Allow panel to correctly find the the path of frontend
> +      ./0004-Replace-static-path-with-placeholder-in-panel.patch
> +    ];
> +
> +    postPatch = ''
> +      rm -rf common daemon
> +      cp -r ${finalAttrs.daemon} daemon
> +      cp -r ${finalAttrs.common}/lib/node_modules/${finalAttrs.common.pname} common

I would not rely on pname matching the node_modules directory.
