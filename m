From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waydroid-helper: init at 0.1.2
Date: Mon, 24 Feb 2025 00:02:16 +0000
Message-ID: <378653.rc1966939884@nixpkgs.nixlore.dev>
In-Reply-To: <378653.patch.267395e20bc7@nixpkgs.nixlore.dev>
References: <378653@nixpkgs.nixlore.dev> <378653.patch.267395e20bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378653#discussion_r1966939884
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace dbus/meson.build \
> +      --replace-fail "dbus_policy_dir," "'${placeholder "out"}/share/dbus-1/system.d'," \
> +      --replace-fail "dbus_service_dir," "'${placeholder "out"}/share/dbus-1/system-services',"
> +    substituteInPlace systemd/meson.build \
> +      --replace-fail ": systemd_system_unit_dir" ": '${placeholder "out"}/lib/systemd/system'" \
> +      --replace-fail ": systemd_user_unit_dir" ": '${placeholder "out"}/lib/sysusers.d'"
> +    sed -i '/test(/{N;/Validate appstream file/!b;:a;N;/)/!ba;d}' data/meson.build

It could be helpful if you added a comment about why this is being done/what this does.
