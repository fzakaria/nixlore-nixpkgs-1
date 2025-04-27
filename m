From: "TheChronicler" <TheChronicler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nginx: location sorts break regex matching
Date: Sun, 27 Apr 2025 05:41:28 +0000
Message-ID: <402211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402211
X-GitHub-Login: TheChronicler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When having multiple location regex entries in the nginx config, they are sorted and the ordering is discarded but nginx evaluates location regexes based on the order.
From https://nginx.org/en/docs/http/ngx_http_core_module.html#location:
> Then regular expressions are checked, in the order of their appearance in the configuration file. The search of regular expressions terminates on the first match, and the corresponding configuration is used. 

My guess is, that the probem is [this line](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/services/web-servers/nginx/default.nix#L533), as it sorts the location entries.

Below is an example where I want to configure nginx to redirect all requests to index.php and serve files through that. Due to the location entries being sorted a redirect loop is the result. When trying to access style.css the request is redirected to index.php/style.css which in turn is redirected to /index.php/index.php/style.css and so on. 




### Steps to reproduce
Use the following nix config and try to access `style.css`.

```{ config, lib, pkgs, ... }:
{
	services.nginx = {
		enable = true;
		virtualHosts."_" = {
			listen = [ {
				addr = "0.0.0.0";
				port = 80;
				ssl = false;
			} ];
			locations."~ \\.php(?:$|/)" = {
				return = 200;
			};
			locations."~ \\.(?:css)$" = {
				tryFiles = "$uri /index.php$request_uri";
			};
			locations."/" = {
				tryFiles = "$uri $uri/ /index.php$request_uri";
			};
		};
	};
}
```


And the generated nginx.conf is

```
...
http {
	...
	server {
		listen 0.0.0.0:80 ;
		server_name _ ;
		location / {
			try_files $uri $uri/ /index.php$request_uri;
		}
		location ~ \.(?:css)$ {
			try_files $uri /index.php$request_uri;
		}
		location ~ \.php(?:$|/) {
			return 200;
		}
	}
}
```

As you can see, the \\.php-Entry in now at the end and will never evaluate when trying to access a `style.css`

### Expected behaviour

The location entries should not be sorted and the ordering should be kept as it can be relevant

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/8rb50qg3macvs6y7i0fll37nsw2sifyc-stdenv-linux
copying path '/nix/store/8rb50qg3macvs6y7i0fll37nsw2sifyc-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.717296.5630cf13ccea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



### Notify maintainers

@SuperSandro2000 @Izorkin 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402211
