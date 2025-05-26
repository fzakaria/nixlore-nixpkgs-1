From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Squid: 6.13 -> 7.0.1
Date: Mon, 26 May 2025 10:29:36 +0000
Message-ID: <384972.c2909231768@nixpkgs.nixlore.dev>
In-Reply-To: <384972@nixpkgs.nixlore.dev>
References: <384972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384972#issuecomment-2909231768
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Chaostheorie it was present in Squid 6. It's used for SSL re-signing. Here's how I was calling it (in my `squid.conf`):

```
      sslcrtd_program ${pkgs.squid}/libexec/security_file_certgen -s /var/lib/squid/ssl_db -M 4MB
      sslcrtd_children 5 startup=1 idle=1
```
