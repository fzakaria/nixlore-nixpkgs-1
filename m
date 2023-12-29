From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Fri, 29 Dec 2023 19:06:54 +0000
Message-ID: <276496.rc1438376854@nixpkgs.nixlore.dev>
In-Reply-To: <276496.rc1438374310@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.rc1438374310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1438376854
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -142,26 +148,23 @@ in
> [...]
> -          forceSSL = mkDefault true;
> -          enableACME = mkDefault true;
> +          root = cfg.package;
>            locations."/" = {
> -            root = cfg.package;
>              index = "index.php";
>              extraConfig = ''
> -              location ~* \.php(/|$) {

Can simply change the root directory to `${cfg.package}/public_html`. But this will lead to errors in the operation of the site.
```
Dec 24 09:46:21 test roundcube[92647]: Stack trace:
Dec 24 09:46:21 test roundcube[92647]: #0 /nix/store/v4y7p4y4yc1r4sa9vv21xhsmdsj8h984-roundcube-1.6.5/plugins/zipdownload/zipdownload.php(58): zipdownload->download_menu()
Dec 24 09:46:21 test roundcube[92647]: #1 /nix/store/v4y7p4y4yc1r4sa9vv21xhsmdsj8h984-roundcube-1.6.5/program/lib/Roundcube/rcube_plugin_api.php(105): zipdownload->init()
Dec 24 09:46:21 test roundcube[92647]: #2 /nix/store/v4y7p4y4yc1r4sa9vv21xhsmdsj8h984-roundcube-1.6.5/program/include/rcmail.php(160): rcube_plugin_api->init()
Dec 24 09:46:21 test roundcube[92647]: #3 /nix/store/v4y7p4y4yc1r4sa9vv21xhsmdsj8h984-roundcube-1.6.5/program/include/rcmail.php(93): rcmail->startup()
Dec 24 09:46:21 test roundcube[92647]: #4 /nix/store/v4y7p4y4yc1r4sa9vv21xhsmdsj8h984-roundcube-1.6.5/index.php(43): rcmail::get_instance()
Dec 24 09:46:21 test roundcube[92647]: #5 /nix/store/v4y7p4y4yc1r4sa9vv21xhsmdsj8h984-roundcube-1.6.5/public_html/index.php(26): include('...')
Dec 24 09:46:21 test roundcube[92647]: #6 {main}
```
When adding plugins and using symbolic links, the result is that the roundcube package without plugins is used.
To solve this problem, need to build the rouncube with plugins package without using symbolic links.
