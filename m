From: "plredmond" <plredmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.nginx.virtualHosts with forceSSL=true are open to a (minor) host-injection attack
Date: Thu, 28 Dec 2023 08:02:38 +0000
Message-ID: <277271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277271
X-GitHub-Login: plredmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The current implementation of `services.nginx.virtualHosts.<virtual-host>.forceSSL = true;` leaves servers open to host-header injection attacks because no default_server is in place. In particular, line 380 in [nginx/default.nix](https://github.com/NixOS/nixpkgs/blob/9c42d256323ec508af4f26094d4fc4b956c43336/nixos/modules/services/web-servers/nginx/default.nix#L373-L383), `return ${toString vhost.redirectCode} https://$host$request_uri;` uses an un-validated `$host` provided by the client request.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable nginx with some virtual host.
2. Turn on `services.nginx.virtualHosts.<virtual-host>.forceSSL` to add the redirect from http to https for that virtualhost.
3. Make a plain-http request to your server with a bogus host header: `curl -v http://<your-server> --header 'Host: example.com'`

### Behavior
* **EXPECTED BEHAVIOR:** Redirect points at `https://<your-server>`
* **ACTUAL BEHAVIOR:** Redirect points at `https://example.com`

### Additional context
I am not an expert on web security. The redirect definitely ought not to use the un-validated `$host` value specified by the client in its response. The practice of setting up a default_server to blackhole requests that do not match the expected host (https://github.com/h5bp/server-configs-nginx/blob/main/conf.d/.default.conf) is one mitigation.

### Notify maintainers

I don't see any maintainers listed in `nixpkgs/nixos/modules/services/web-servers/nginx` and there are too many people in `git blame` so I don't know who to notify.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277271
