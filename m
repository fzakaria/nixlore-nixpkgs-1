From: "e-v-o-l-v-e" <e-v-o-l-v-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/opencloud: no default user
Date: Sat, 28 Jun 2025 13:59:07 +0000
Message-ID: <420768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420768
X-GitHub-Login: e-v-o-l-v-e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hello

I am unable to connect as a user to opencloud via the webui
There seem to be no default account, i tried creating one or use demo account the environment option, but could not connect anyway : 

"Logon failed. Please verify your credentials and try again."

Is there a default i could not find ? or are we supposed to spin up and exterior instance to create an account and the import it's config files ?

### Steps to reproduce

configure opencloud as a service, connect to it via the web ui

```nix
opencloud.nix
{ config, ... }:
{
  services.opencloud = {
    enable = true;
    url = "https://test.cloud.example.com";
    environment = {
      OC_INSECURE = "true"; # i use caddy
      PROXY_TLS = "false";
    };
  };
}
```

### Expected behaviour

there should be a default account, with password and login set to admin, or at least an option to set one

### Screenshots

_No response_

### Relevant log output

```console
juin 28 15:24:57 druss opencloud[9734]: {"level":"error","service":"idm","bind_dn":"uid=admin,ou=users,o=libregraph-idm","op":"bind","remote_addr":"127.>
j
```

### Additional context

sorry if this is a skill issue

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`

### Notify maintainers

@christoph-heiss 
@K900 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420768
