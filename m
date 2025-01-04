From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nginx option defaultListen doesn't consider unix socket paths
Date: Sat, 04 Jan 2025 17:02:30 +0000
Message-ID: <370905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370905
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The option `services.nginx.defaultListen` maps into a nginx http->server section for each defined virtual host, but this transform always sets a value on the port attribute. The mapping code assumes the addr attribute is always of type AF_INET, while AF_UNIX is also possible.

## Steps To Reproduce

The nixos module stub below results in the nginx configuration stub below. Note that a port is appended to the unix socket segment.
```nix
services.nginx = {
  enable = true;
  defaultListen = [
    { addr = "unix:/run/nginx/virtualhosts.sock"; port = null; ssl = true; }
  ];

  virtualHosts = {
    "default" = {
      default = true;
      rejectSSL = true;
      locations."/".return = "404";
    };
  };
};
```
```text
http {
server {
  listen unix:/run/nginx/virtualhosts.sock:443 ssl default_server ; # <-- port is added here
  server_name default ;
  ssl_reject_handshake on;
  location / {
    return 404;
  }
}
}
```
## Expected behavior

The mapping code should not force a port if the addr has prefix `unix:`.
If port attribute remains at null, the port will not be written out to the nginx configuration, effectively omitting the ":443" from the above snippet

## Additional context

Code in question is here (I think)

https://github.com/NixOS/nixpkgs/blob/6df24922a1400241dae323af55f30e4318a6ca65/nixos/modules/services/web-servers/nginx/default.nix#L304-L314

## Metadata
```text
[bert-proesmans@development:~/nix]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```
## Notify maintainers

No meta tag or maintainers reference, so falling back to;
- @SuperSandro2000 because of last commit author of options file on main
- @RaitoBezarius git blame result on code block in question

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370905
