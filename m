From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] OpenSSL maintenance 2024/09
Date: Sat, 07 Sep 2024 11:00:09 +0000
Message-ID: <339614.rc1748047650@nixpkgs.nixlore.dev>
In-Reply-To: <339614.patch.5b19e716f375@nixpkgs.nixlore.dev>
References: <339614@nixpkgs.nixlore.dev> <339614.patch.5b19e716f375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339614#discussion_r1748047650
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -425,6 +425,8 @@
>  - Minimal installer ISOs are no longer built on the small channel.
>    Please obtain installer images from the full release channels.
>  
> +- `openssl` now defaults to the latest version line `3.3.x`, instead of `3.0.x` before. While there should be no major code imcompatibilities, newer OpenSSL versions typically strengthen the default security level. This means, that you may have to explicitely allow older/weak ciphers, hashes and key lengths again. See: [OpenSSL security level documentation](https://docs.openssl.org/1.1.1/man3/SSL_CTX_set_security_level/).

```suggestion
- `openssl` now defaults to the latest version line `3.3.x`, instead of `3.0.x` before. While there should be no major code incompatibilities, newer OpenSSL versions typically strengthen the default security level. This means that you may have to explicitly allow weak ciphers, hashes and key lengths if necessary. See: [OpenSSL security level documentation](https://docs.openssl.org/3.3/man3/SSL_CTX_set_security_level/).
```

Perhaps we should also mention that we’ll be tracking the latest release branch from here on out and that you shouldn’t expect the old versions to stick around?
