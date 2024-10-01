From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openldap: Duplicate attributeType for memberOf
Date: Tue, 01 Oct 2024 00:49:14 +0000
Message-ID: <345610.c2384566647@nixpkgs.nixlore.dev>
In-Reply-To: <345610@nixpkgs.nixlore.dev>
References: <345610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345610#issuecomment-2384566647
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, that isn't the error that stopped slapd from running. The actual error was:
```
Oct 01 10:33:49 servers2 slapd[350805]: main: TLS init def ctx failed: -1 error:0A0000B9:SSL routines::no cipher match
```
This obscure message was because the permissions on the ACME private key were wrong.

This is because the setting, as recommended in the wiki:
```
security.acme.defaults.group = "certs";
```
Didn't appear to do anything. I had to set `security.acme.certs.<xxx>.group` for this to work.
