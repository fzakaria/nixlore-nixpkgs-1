From: "kroppt" <kroppt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: radicale: auth socket connect fails with "Address family not supported by protocol"
Date: Thu, 20 Mar 2025 05:33:32 +0000
Message-ID: <391477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391477
X-GitHub-Login: kroppt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The `radicale` Nix service hardcodes the value of `RestrictAddressFamilies` in the systemd service:

`RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];`

This restricts the service from being able to open sockets. A workaround is to append the UNIX socket family to the systemd configuration:

`systemd.services.radicale.serviceConfig.RestrictedAddressFamilies = pkgs.lib.mkAfter [ "AF_UNIX" ];`

This is a bug for the package because the user experience can be improved. Given the nature of the error, it's not obvious what the root cause is. I believe this may have been overlooked because the `dovecot_socket` option is new in 3.3.1.

### Steps to reproduce

Set up Radicale with the following configuration:

```nix
services.radicale = {
  enable = true;
  settings = {
    server.hosts = [ "0.0.0.0:1234" "[::]:1234" ];
    auth = {
      type = "dovecot";
      dovecot_socket = "/var/run/dovecot/auth-client";
    };
  };
};
```

And set up Dovecot with the following configuration:
```nix
services.dovecot2 = {
  enable = true;
  extraConfig = ''
    service auth {
      unix_listener /var/run/dovecot/auth-client {
        mode = 0660
        user = radicale
        group = radicale
      }
    }
  '';
};
```

Then, when reaching out to Radicale, the authentication attempt should trigger the error in the logs. The client will receive a 500 response.

### Expected behaviour

Radicale successfully connects to the Dovecot socket to authenticate incoming requests.

### Screenshots

_No response_

### Relevant log output

```console
Mar 20 00:48:12 snip radicale[63183]: [2025-03-20 00:48:12 -0400] [63183/Thread-191 (process_request_thread)] [INFO] PROPFIND request for '/snip/file/' with depth '0' received from 127.0.0.1 (forwarded for 'x.x.x.x') using 'snip device'
Mar 20 00:48:12 snip radicale[63183]: [2025-03-20 00:48:12 -0400] [63183/Thread-191 (process_request_thread)] [INFO] Authentication request (dovecot): 'snipuser'
Mar 20 00:48:12 snip radicale[63183]: [2025-03-20 00:48:12 -0400] [63183/Thread-191 (process_request_thread)] [ERROR] An exception occurred during PROPFIND request on '/snip/file/': [Errno 97] Address family not supported by protocol
```

### Additional context

This occurred using Radicale 3.3.1 and Dovecot 2.3.21.1.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.715729.a1185f4064c1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@dotlambda
@erictapen 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391477
