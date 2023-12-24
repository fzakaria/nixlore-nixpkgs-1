From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Sun, 24 Dec 2023 19:44:12 +0000
Message-ID: <276496.rc1435872364@nixpkgs.nixlore.dev>
In-Reply-To: <276496.rc1435867925@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.rc1435867925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1435872364
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -148,21 +153,20 @@ in
> [...]
> -            root = cfg.package;
>              index = "index.php";
>              extraConfig = ''
> -              location ~* \.php(/|$) {
> -                fastcgi_split_path_info ^(.+\.php)(/.+)$;
> -                fastcgi_pass unix:${fpm.socket};
> -
> -                fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;

This setting is already included in fastcgi.conf file.
```diff
--- /nix/store/56k504vw3yvjr4hv3x0fy4zv0gl6m888-nginxQuic-1.25.3/conf/fastcgi_params    1970-01-01 00:00:01.000000000 +0000
+++ /nix/store/56k504vw3yvjr4hv3x0fy4zv0gl6m888-nginxQuic-1.25.3/conf/fastcgi.conf      1970-01-01 00:00:01.000000000 +0000
@@ -1,4 +1,5 @@

+fastcgi_param  SCRIPT_FILENAME    $document_root$fastcgi_script_name;
 fastcgi_param  QUERY_STRING       $query_string;
 fastcgi_param  REQUEST_METHOD     $request_method;
 fastcgi_param  CONTENT_TYPE       $content_type;

```
