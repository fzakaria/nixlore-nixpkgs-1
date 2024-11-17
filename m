From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy_nginx: allow placing the login page itself under a separate domain
Date: Sun, 17 Nov 2024 19:54:06 +0000
Message-ID: <273234.c2481500737@nixpkgs.nixlore.dev>
In-Reply-To: <273234@nixpkgs.nixlore.dev>
References: <273234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273234#issuecomment-2481500737
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a feeling this PR might have something to do with the regression we're saying when updating from 23.11 to 24.05.

The problem is that static website that runs behind oauth2-proxy is returning default nginx 401 error.

Looking into nginx conf that gets generated I see:
```
server {
        listen 0.0.0.0:443 ssl ;
        listen [::0]:443 ssl ;
        server_name my-domain.cz ;
        http2 on;
        ssl_certificate /var/lib/acme/my-domain.cz/fullchain.pem;
        ssl_certificate_key /var/lib/acme/my-domain.cz/key.pem;
        ssl_trusted_certificate /var/lib/acme/my-domain.cz/chain.pem;
        root /home/wiki/var/www/html;
        location ^~ /.well-known/acme-challenge/ {
                root /var/lib/acme/acme-challenge;
                auth_basic off;
                auth_request off;
        }
        location / {
                index index.html;
                error_page 404 /404.html;
                # pass information via X-User and X-Email headers to backend, requires running with --set-xauthrequest flag
                proxy_set_header X-User  $user;
                proxy_set_header X-Email $email;
                # if you enabled --cookie-refresh, this is needed for it to work with auth_request
                add_header Set-Cookie $auth_cookie;
        }
        location /oauth2/auth {
                proxy_pass http://127.0.0.1:4180/oauth2/auth?;
                auth_request off;
                proxy_set_header X-Scheme         $scheme;
                # nginx auth_request includes headers but not body
                proxy_set_header Content-Length   "";
                proxy_pass_request_body           off;
                include /nix/store/p8q90kcwnnsl1da9rpfnsld90ps1hc7p-nginx-recommended-proxy-headers.conf;
        }
        }
        location @redirectToAuth2ProxyLogin {
                return 307 https://oauth2.my-login.cz/oauth2/start?rd=$scheme://$host$request_uri;
                auth_request off;
        }
        auth_request /oauth2/auth;
        error_page 401 = @redirectToAuth2ProxyLogin;
        # set variables being used in locations."/".extraConfig
        auth_request_set $user   $upstream_http_x_auth_request_user;
        auth_request_set $email  $upstream_http_x_auth_request_email;
        auth_request_set $auth_cookie $upstream_http_set_cookie;
}
```
Note `error_page 401 = @redirectToAuth2ProxyLogin;`. But when running curl agaist the server I get HTML response 401 from nginx so this is clearly not working.
```
<html>
<head><title>401 Authorization Required</title></head>
<body>
<center><h1>401 Authorization Required</h1></center>
<hr><center>nginx</center>
</body>
</html>
```
It's possible that this is just the miss-configuration of some sort since even configuring this originally to work with keycloak service deployed to the same machine was very finicky and there were few broken changes in the oauth2-proxy module and update of keycloak. But the main problem we're facing now is that redirect is not working as it suppose to.

I think this is related to presence of `extraConfig` for the nginx location. The workaround is to add:
```
        extraConfig = ''
          # your custom stuff......
          error_page 401 = @redirectToAuth2ProxyLogin;
          auth_request_set $user   $upstream_http_x_auth_request_user;
          auth_request_set $email  $upstream_http_x_auth_request_email;
          auth_request_set $auth_cookie $upstream_http_set_cookie;
        '';

```
