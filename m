From: "FredeHoey" <FredeHoey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-cxx: init at 2.6.1
Date: Wed, 24 Dec 2025 08:24:18 +0000
Message-ID: <417589.rc2645115512@nixpkgs.nixlore.dev>
In-Reply-To: <417589.rc2645093646@nixpkgs.nixlore.dev>
References: <417589@nixpkgs.nixlore.dev> <417589.rc2645093646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417589#discussion_r2645115512
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbus-cxx/package.nix b/pkgs/by-name/db/dbus-cxx/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +<busconfig></busconfig>
> +    EOF
> +    dbus-daemon --address=DBUS_SESSION_BUS_ADDRESS --fork --config-file=$DBUS_CONFIG
> +    ctest
> +    runHook postCheck
> +  '';
> +
> +  buildInputs = [ libsigcxx30 ];

Also if it's required for building for the target architecture? It's a direct runtime dependency for the library
