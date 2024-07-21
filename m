From: "imol-ai" <imol-ai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hash-slinger TLSA failing because of wrong M2Crypto version
Date: Sun, 21 Jul 2024 21:07:48 +0000
Message-ID: <328991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328991
X-GitHub-Login: imol-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running the 'tlsa' binary from the hash-slinger package, we get warnings about syntax, and the command fails with: "M2Crypto.SSL.SSLError: wrong version number"

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable the hash-slinger package from nixpkgs-unstable.
2. Run: `tlsa  --create --selector 1 --protocol tcp -p 25 --create mail.example.com`

### Expected behavior
The command should output the required TLSA records to stdout.

### Screenshots
```
[root@tempelhof:~]# tlsa  --create --selector 1 --protocol tcp -p 25 --create mail.example.com
/nix/store/y7is27s67cj31xpv15hln5hk3by678dg-hash-slinger-3.3/bin/.tlsa-wrapped:499: SyntaxWarning: invalid escape sequence '\d'
  """name is the name of the RR in the format: /^(_\d{1,5}|\*)\._(tcp|udp|sctp)\.([a-z0-9]*\.){2,}$/
/nix/store/y7is27s67cj31xpv15hln5hk3by678dg-hash-slinger-3.3/bin/.tlsa-wrapped:517: SyntaxWarning: invalid escape sequence '\#'
  return '%s IN TYPE52 \# %s %s%s%s%s' % (self.name, (len(self.cert)/2)+3 , self._toHex(self.usage), self._toHex(self.selector), self._toHex(self.mtype), self.cert)
/nix/store/y7is27s67cj31xpv15hln5hk3by678dg-hash-slinger-3.3/bin/.tlsa-wrapped:558: SyntaxWarning: invalid escape sequence '\d'
  if not re.match('^(_\d{1,5}|\*)\._(tcp|udp|sctp)\.([-a-z0-9]*\.){2,}$', self.name):
/nix/store/y7is27s67cj31xpv15hln5hk3by678dg-hash-slinger-3.3/bin/.tlsa-wrapped:564: SyntaxWarning: invalid escape sequence '\.'
  return re.split('\.', self.name)[1][1:]
/nix/store/y7is27s67cj31xpv15hln5hk3by678dg-hash-slinger-3.3/bin/.tlsa-wrapped:568: SyntaxWarning: invalid escape sequence '\.'
  if re.split('\.', self.name)[0][0] == '*':
/nix/store/y7is27s67cj31xpv15hln5hk3by678dg-hash-slinger-3.3/bin/.tlsa-wrapped:571: SyntaxWarning: invalid escape sequence '\.'
  return re.split('\.', self.name)[0][1:]
Warning: initial query using resolver config file was not secure (try option --resolvconf="").
Traceback (most recent call last):
  File "/nix/store/y7is27s67cj31xpv15hln5hk3by678dg-hash-slinger-3.3/bin/.tlsa-wrapped", line 870, in <module>
    sslStartTLSConnect(connection, (str(address), int(connection_port)), args.starttls)
  File "/nix/store/y7is27s67cj31xpv15hln5hk3by678dg-hash-slinger-3.3/bin/.tlsa-wrapped", line 252, in sslStartTLSConnect
    ret = connection.connect_ssl()
          ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/431il3v53hznc06dm9adl88c403d4gix-python3.12-m2crypto-0.41.0/lib/python3.12/site-packages/M2Crypto/SSL/Connection.py", line 312, in connect_ssl
    return m2.ssl_connect(self.ssl, self._timeout)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
M2Crypto.SSL.SSLError: wrong version number
```
### Additional context
Running it with the option --resolvconf="" as said in the warning, does not affect the M2Crypto error.

### Notify maintainers
@leenaars

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.11 (Vicuna), 24.11.20240721.c19d62a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328991
