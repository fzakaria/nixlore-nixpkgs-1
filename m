From: "7FM" <7FM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `git clone` fails inside dockerTools.buildNixShellImage
Date: Wed, 21 Feb 2024 10:12:51 +0000
Message-ID: <290400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290400
X-GitHub-Login: 7FM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I can not clone git repositories inside containers that were created with `dockerTools.buildNixShellImage`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a container:
```
{ dockerTools, mkShellNoCC, git }:

dockerTools.buildNixShellImage {
  tag = "latest";
  drv = mkShellNoCC {
    nativeBuildInputs = [
      git
    ];
  };
}
```
2. `docker run -it nix-shell-env:latest`
3. `git clone https://github.com/NixOS/nixpkgs`
Error messages with verbose logging:
```
[nix-shell:~]$ GIT_CURL_VERBOSE=1 GIT_TRACE=1 git clone https://github.com/NixOS/nixpkgs
10:02:42.836871 git.c:463               trace: built-in: git clone https://github.com/NixOS/nixpkgs
Cloning into 'nixpkgs'...
10:02:42.844725 run-command.c:659       trace: run_command: git remote-https origin https://github.com/NixOS/nixpkgs
10:02:42.845992 git.c:749               trace: exec: git-remote-https origin https://github.com/NixOS/nixpkgs
10:02:42.846005 run-command.c:659       trace: run_command: git-remote-https origin https://github.com/NixOS/nixpkgs
10:02:42.849783 http.c:845              == Info: Couldn't find host github.com in the .netrc file; using defaults
10:02:42.850809 http.c:845              == Info: Host github.com:443 was resolved.
10:02:42.850815 http.c:845              == Info: IPv6: (none)
10:02:42.850817 http.c:845              == Info: IPv4: 140.82.121.3
10:02:42.850836 http.c:845              == Info:   Trying 140.82.121.3:443...
10:02:42.852603 http.c:845              == Info: Connected to github.com (140.82.121.3) port 443
10:02:42.853432 http.c:845              == Info: ALPN: curl offers h2,http/1.1
10:02:42.853524 http.c:845              == Info: TLSv1.3 (OUT), TLS handshake, Client hello (1):
10:02:42.855681 http.c:845              == Info: TLSv1.3 (IN), TLS handshake, Server hello (2):
10:02:42.855790 http.c:845              == Info: TLSv1.3 (IN), TLS handshake, Encrypted Extensions (8):
10:02:42.855802 http.c:845              == Info: TLSv1.3 (IN), TLS handshake, Certificate (11):
10:02:42.856143 http.c:845              == Info: TLSv1.3 (OUT), TLS alert, unknown CA (560):
10:02:42.856148 http.c:845              == Info: OpenSSL/3.0.13: error:16000069:STORE routines::unregistered scheme
10:02:42.856153 http.c:845              == Info: Closing connection
fatal: unable to access 'https://github.com/NixOS/nixpkgs/': OpenSSL/3.0.13: error:16000069:STORE routines::unregistered scheme
```
### Expected behavior
Be able to clone git repositories.

### Additional context
Git clone works when running the container with  `docker run -it nix-shell-env:latest /bin/sh` and using the full nix path to the git binary.
Note that the `env` is empty in this case.

Just took a look at the `env` of  `docker run -it nix-shell-env:latest`. The problem seems to be:
```
NIX_SSL_CERT_FILE=/no-cert-file.crt
```
With `unset NIX_SSL_CERT_FILE` or `NIX_SSL_CERT_FILE` set to the value of `SSL_CERT_FILE`, git clone works too.

### Notify maintainers

@infinisil (since you introduced buildNixShellImage in https://github.com/NixOS/nixpkgs/pull/172736)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290400
