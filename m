From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] angie: init at 1.4.0
Date: Sun, 17 Dec 2023 14:03:19 +0000
Message-ID: <268806.c1859181821@nixpkgs.nixlore.dev>
In-Reply-To: <268806@nixpkgs.nixlore.dev>
References: <268806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268806#issuecomment-1859181821
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to advertise `angie` and the Quic variants in the description of `services.nginx.package`?

This variant?
```diff
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index e4f02692daed..2d61b6d0f909 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -649,6 +649,9 @@ in
           Nginx package to use. This defaults to the stable version. Note
           that the nginx team recommends to use the mainline version which
           available in nixpkgs as `nginxMainline`.
+          To support the HTTP/3 protocol, must use the `nginxQuic` or `angieQuic` package.
+          Can also use Nginx forks - `angie`, `openresty` or `tengine` package.
         '';
       };

```

> The proposed changes where i change the test parametrization from strings to derivations are not _required_, just a suggestion. If you do chose to adopt them, please also do so in `nixos/tests/nginx-variants.nix`.

Update PR.
