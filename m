From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modules/firefly-iii: dormant cache prevents updating
Date: Sun, 01 Dec 2024 05:38:05 +0000
Message-ID: <346864.c2509583219@nixpkgs.nixlore.dev>
In-Reply-To: <346864@nixpkgs.nixlore.dev>
References: <346864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346864#issuecomment-2509583219
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I initially hit

```
There is no existing directory at "/nix/store/yrpkbbpjsx59c2k95dwffa339pxy3c7p-firefly-iii-6.1.19/storage/logs" and it could not be
```

after upgrading 6.1.19 -> 6.1.21. I removed `/var/lib/firefly-iii` (never had any data worth saving).

Now `firefly-iii-setup.service` hits this error:

```
In Container.php line 940:

  Target class [auth] does not exist.

In Container.php line 938:

  Class "auth" does not exist

```

I can't even run the artisan script "standalone" far enough to get the `--help` due to the same error message

```
$ sudo -u firefly /nix/store/wq33b59zjgzhf9y0ww6mq50f1zlngwp0-firefly-iii-6.1.21/artisan --helpIn Container.php line 940:

  Target class [auth] does not exist.

In Container.php line 938:

  Class "auth" does not exist

```

I was hoping someone with knowledge of the Laravel framework could help me understand what's going wrong. What is `auth`? Should it come from site configuration or application code? I think those lines of `Container.php` may be some kind of reflection that dynamically looks up classes?

I'm using the default `firefly-iii` package in Nixpkgs, so why doesn't my artisan work? [full config here](https://github.com/charmoniumQ/homelab/blob/main/lib/firefly-iii.nix)
