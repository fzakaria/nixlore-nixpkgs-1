From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx with acme binds to port 8000 for unknown reason
Date: Sun, 01 Dec 2024 14:14:19 +0000
Message-ID: <360775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360775
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I'm trying to configure `security.acme` to use the `dns-01` challenge to obtain certificates for private services. I'm following the [docs](https://nixos.org/manual/nixos/stable/index.html#module-security-acme-config-dns-with-vhosts) and it works.

The problem is that now nginx binds to port 8000, which is not available on my system. So nginx fails.

I can not find the reason that causes nginx to bind to that port. I've tried finding it in the nixpkgs code, though I had trouble orienting myself, as I'm not an expert, yet. I've looked through the generated nginx.conf and included files. I've tried using `nmap` and `curl` to see what's actually hosted behind the port, but couldn't get anything useful out of it. I [asked around](https://discourse.nixos.org/t/nginx-acme-dns-01-tries-to-bind-to-port-8000/56800) with no answers, yet.

I _suspect_ that this port is used for the `http-01` challenge. But I'm not using that. So IMO it shouldn't be running.

## Steps To Reproduce

Steps to reproduce the behavior:

Configure acme
```nix
{
  security.acme = {
    acceptTerms = true;
    defaults = {
      email = "your@mail.com";
      dnsProvider = "cloudflare";
      credentialFiles = {
        CF_DNS_API_TOKEN_FILE = "/path/to/your/api/token";
      };
    };
  };
}
```
and then, for each nginx virtual host
```nix
{
  services.nginx.virtualHosts."sub.domain" = {
    # ...
    forceSSL = true;
    enableACME = true;
    acmeRoot = null;
  };
}
```
## Expected behavior

nginx should not bind to port 8000

## Screenshots

n/a

## Additional context

n/a

## Metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.51, NixOS, 24.05 (Uakari), 24.05.20240916.086b448`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qkzr5clkyq7j6n43qs5ff73in6c3wacv-source`

## Notify maintainers

Not sure about official maintainers, so mentioning from git blame: @stuebinm @infinisil @yu-re-ka @YorikSar

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360775
