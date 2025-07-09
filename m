From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] sage: unpin python, adapt to scipy 1.16 update
Date: Wed, 09 Jul 2025 19:58:34 +0000
Message-ID: <423832.c3053832054@nixpkgs.nixlore.dev>
In-Reply-To: <423832@nixpkgs.nixlore.dev>
References: <423832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423832#issuecomment-3053832054
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `labplot` failure is unrelated. It happens because `readstat` is broken (cc @swflint):

```
configure.ac:43: warning: macro 'AM_ICONV' not found in library
autoreconf: running: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf --force
configure.ac:43: error: possibly undefined macro: AM_ICONV
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
```
A fix similar to #421040 needs to be applied to `readstat`.
