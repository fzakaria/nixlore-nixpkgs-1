From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samsung-unified-linux-driver hash mismatch
Date: Fri, 17 May 2024 11:45:10 +0000
Message-ID: <312209.c2117416954@nixpkgs.nixlore.dev>
In-Reply-To: <312209@nixpkgs.nixlore.dev>
References: <312209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312209#issuecomment-2117416954
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stills fails for me, even on master 
```console
$ git branch | head -1
* (HEAD detached at ea77cefecb0a)

$ nix-build --option build-use-chroot true -K -A samsung-unified-linux-driver
these 2 derivations will be built:
  /nix/store/xqmbyxa1r4xkfg6r7kgv58ll9pfzmqh1-UnifiedLinuxDriver-4.01.17.tar.gz.drv
  /nix/store/mp003g5qayicb25z510z1jjdd6c1mdbp-samsung-UnifiedLinuxDriver-4.01.17.drv
building '/nix/store/xqmbyxa1r4xkfg6r7kgv58ll9pfzmqh1-UnifiedLinuxDriver-4.01.17.tar.gz.drv'...

trying http://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-4.01.17.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1435  100  1435    0     0   4783      0 --:--:-- --:--:-- --:--:--  4815
error: hash mismatch in fixed-output derivation '/nix/store/xqmbyxa1r4xkfg6r7kgv58ll9pfzmqh1-UnifiedLinuxDriver-4.01.17.tar.gz.drv':
         specified: sha256-oBuDuZy3cGhVNoXGXY5iZ4/rRQ8moCz7wC28i/e/Y+8=
            got:    sha256-QvI9Jf7nx3fqtxQY7PGdVbZP7L5C6osEtlQSzFcKaqA=
```
Each time it gets a different hash. Verifying the downloaded source file:
```console
$ wget http://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-4.01.17.tar.gz
--2024-05-17 08:42:36--  http://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-4.01.17.tar.gz
Resolving www.bchemnet.com (www.bchemnet.com)... 108.178.7.22
Connecting to www.bchemnet.com (www.bchemnet.com)|108.178.7.22|:80... connected.
HTTP request sent, awaiting response... 200 OK
Length: 1524 (1,5K)
Saving to: ‘UnifiedLinuxDriver-4.01.17.tar.gz.1’

UnifiedLinuxDriver-4.01.17.tar.gz.1                   100%[======================================================================================================================>]   1,49K  --.-KB/s    in 0s

2024-05-17 08:42:37 (57,8 MB/s) - ‘UnifiedLinuxDriver-4.01.17.tar.gz.1’ saved [1524/1524]

$ file UnifiedLinuxDriver-4.01.17.tar.gz
UnifiedLinuxDriver-4.01.17.tar.gz: JavaScript source, ASCII text
```
So, the source is not a tar.gz archive, but a JavaScript source code file.
