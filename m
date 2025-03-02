From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: add simple listen.host setting, add example
Date: Sun, 02 Mar 2025 13:32:39 +0000
Message-ID: <386318.rc1976629515@nixpkgs.nixlore.dev>
In-Reply-To: <386318.rc1976610856@nixpkgs.nixlore.dev>
References: <386318@nixpkgs.nixlore.dev> <386318.rc1976610856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386318#discussion_r1976629515
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/vhost-options.nix b/nixos/modules/services/web-servers/h2o/vhost-options.nix
> @@ -57,7 +58,8 @@ in
>                  config.services.h2o.defaultHTTPListenPort
>                '';
>                description = ''
> -                Override the default HTTP port for this virtual host.
> +                Override the default HTTP port for this virtual host. See
> +                <https://h2o.examp1e.net/configure/base_directives.html#listen>.

Why would a user expect `services.h2o.hosts.<name>.http.port` to be anything other than the port when the name is `port` & type is `types.port`? This adding more words here is going to make this more confusing than 16-bit integer? https://search.nixos.org/options?channel=unstable&show=services.h2o.hosts.%3Cname%3E.http.port&from=0&size=50&sort=relevance&type=packages&query=.http.port Other options are not adding so much…
