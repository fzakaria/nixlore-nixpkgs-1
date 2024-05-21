From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Don't copy nginx/httpd vhost options to service modules using nginx
Date: Tue, 21 May 2024 14:27:04 +0000
Message-ID: <313412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313412
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
For instance `services.jirafeau` and `services.dolibarr` expose all of these options below `services.X.nginx`. There are a lot more cases that are trivial to find.

I think this is a bad practice and has the following downsides:
* every nixos module and every option increases the evaluation time. In this case for no good reason. I think this is a cheap way to save a bit of this.
* when searching for nginx options in `configuration.nix(8)`, you have to skip numerous copies of the actual module until you're actually down at nginx. This is annoying.
  That said, you can't just use one of the other modules to check which virtualHost options. E.g. `dolibarr` has altered the defaults of `forceSSL` and `enableACME`, so you can't trust other options that look like nginx options in the man page.
* some of the options don't even make any sense: for instance no virtual host that reverse proxies a service should need `globalRedirect`.

Since I have an nginx bias, all of the above is written with focus on nginx. The same applies to modules exposing httpd's options, of course.

### Expected "behavior"

IMHO this is a symptom of not understanding how merging inside the module system works (i.e. you can just define the relevant portions in your `service.nix`). Given the issues associated with this I'd suggest to

* rip all of the options out and give a concise eval-error describing what to do instead (i.e. `services.nginx.virtualHosts.${config.services.foo.hostName}.X`).
* provide examples in the option's descriptions and perhaps the manual on how to do it properly.
* mention somewhere in e.g. the contribution docs that this is considered an anti-pattern.

cc @infinisil @roberth @aanderse @Guekka @NetaliDev @vtuan10 @melvyn2 @RaitoBezarius  for opinions.


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313412
