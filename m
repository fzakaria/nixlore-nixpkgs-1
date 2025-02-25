From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/redmine: Can't send email via system-sendmail + Postfix due to hardening (since NixOS 24.11)
Date: Tue, 25 Feb 2025 12:15:29 +0000
Message-ID: <384998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384998
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When Redmine is configured to use `system-sendmail` (`email_delivery.delivery_method = ":sendmail";`, `email_delivery.sendmail_settings.location = "${pkgs.system-sendmail}/bin/sendmail";`) and Postfix is installed, Redmine can't send email messages.

### Steps to reproduce

* Configure NixOS with `services.redmine.enable = true;` and `services.postfix.enable = true;` and other options necessary to run Redmine and Postfix.
* Configure Redmine with:
  ```
  services.redmine.settings = {
    default = {
      email_delivery.delivery_method = ":sendmail";
      email_delivery.sendmail_settings.location = "${pkgs.system-sendmail}/bin/sendmail";
    };
  };
  ```
* Try to send a test email in Redmine from Administration => Settings => Email notifications.

### Expected behaviour

Test email sent successfully.

### Screenshots

_No response_

### Relevant log output

```console
Feb 20 15:11:19 hostname bundle[196708]: sendmail: warning: inet_protocols: disabling IPv6 name/address support: Address family not supported by protocol
Feb 20 15:11:19 hostname postfix/sendmail[196708]: warning: inet_protocols: disabling IPv6 name/address support: Address family not supported by protocol
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.75, NixOS, 24.11 (Vicuna), 24.11.714614.c618e28f7025`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-19.09.2370.e10c65cdb35"`
 - nixpkgs: `/run/current-system/nixpkgs`

### Notify maintainers

@felixsinger 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/384998
