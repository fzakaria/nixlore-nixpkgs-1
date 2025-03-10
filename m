From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] xdg-desktop-portal: 1.18.4 -> 1.20.0
Date: Mon, 10 Mar 2025 17:27:48 +0000
Message-ID: <387894.rc1987732897@nixpkgs.nixlore.dev>
In-Reply-To: <387894.rc1987386575@nixpkgs.nixlore.dev>
References: <387894@nixpkgs.nixlore.dev> <387894.rc1987386575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387894#discussion_r1987732897
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/xdg-desktop-portal.nix b/nixos/tests/installed-tests/xdg-desktop-portal.nix
> @@ -1,22 +1,32 @@
> [...]
> -  # Failed to load RealtimeKit property: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.RealtimeKit1 was not provided by any .service files
> -  # Maybe a red herring, enabling PipeWire doesn't fix the location test.
> -  # Failed connect to PipeWire: Couldn't connect to PipeWire
>    testConfig = {
>      environment.variables = {
> -      TEST_IN_CI = 1;
> -      XDG_DATA_DIRS = "${pkgs.xdg-desktop-portal.installedTests}/share/installed-tests/xdg-desktop-portal/share";
> +      GI_TYPELIB_PATH = lib.makeSearchPath "lib/girepository-1.0" [

Kinda, but wrapGApp-ing the Python tests doesn't really work as they're not called directly, they're imported by pytest.
