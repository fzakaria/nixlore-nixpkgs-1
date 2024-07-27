From: "brookst" <brookst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gyb: crashes on startup, complains about missing python module
Date: Sat, 27 Jul 2024 10:22:39 +0000
Message-ID: <329225.c2254105242@nixpkgs.nixlore.dev>
In-Reply-To: <329225@nixpkgs.nixlore.dev>
References: <329225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329225#issuecomment-2254105242
X-GitHub-Login: brookst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. I'm just running into a different issue, but I can reproduce yours if I use an ephemeral shell.
```
> nix-shell -p gyb
[nix-shell:~]$ gyb --version
Traceback (most recent call last):
  File "/nix/store/akild48w36i3k7pc6z8nj0qbp51vmzy4-gyb-1.81/bin/.gyb-wrapped", line 87, in <module>
    import google.oauth2.service_account
ModuleNotFoundError: No module named 'google.oauth2'
```
However I first added it to `systemPackages` and it just worked.
```
> gyb --version
Got Your Back 1.81
jaylee.us/gyb
Jay Lee - jay0lee@gmail.com
Python 3.12.4 64-bit final
google-api-client 2.135.0
Linux-6.6.35-x86_64-with-glibc2.39 x86_64
Path: /nix/store/akild48w36i3k7pc6z8nj0qbp51vmzy4-gyb-1.81/bin
ConfigPath: /nix/store/akild48w36i3k7pc6z8nj0qbp51vmzy4-gyb-1.81/bin
OpenSSL 3.0.14 4 Jun 2024
gmail.googleapis.com connects using TLSv1.3 TLS_AES_256_GCM_SHA384
```
So maybe something else in my `systemPackages` is providing `google.oauth2`?

In any case, this didn't completely work. After setting things up, `gyb` tried to write to a json in the binary directory:
```
...
The authentication flow has completed.
Creating project "Got Your Back Project"...
Checking project status...
 enabling API drive.googleapis.com...
 enabling API gmail.googleapis.com...
 enabling API groupsmigration.googleapis.com...
 enabling API iap.googleapis.com...
 enabling API vault.googleapis.com...
Creating Service Account
ERROR: [Errno 30] Read-only file system: '/nix/store/akild48w36i3k7pc6z8nj0qbp51vmzy4-gyb-1.81/bin/oauth2service.json'
```
