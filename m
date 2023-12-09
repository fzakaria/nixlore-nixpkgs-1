From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zapzap: init at 4.5.5.2
Date: Sat, 09 Dec 2023 23:27:25 +0000
Message-ID: <268553.rc1421608611@nixpkgs.nixlore.dev>
In-Reply-To: <268553.rc1420994515@nixpkgs.nixlore.dev>
References: <268553@nixpkgs.nixlore.dev> <268553.rc1420994515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268553#discussion_r1421608611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    dbus-python
> +    pyqt6
> +    pyqt6-webengine
> +    pyqt6-sip
> +  ];
> +
> +  prePatch = "export HOME=$(mktemp -d)";
> +

I've moved out above to the correct phase because we don't need it that early and generally prePatch should only prepare files to apply patches.
