From: "awarrenlove" <awarrenlove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.swoole: 5.0.3 -> 5.1.2
Date: Wed, 07 Feb 2024 15:17:44 +0000
Message-ID: <275176.c1932266161@nixpkgs.nixlore.dev>
In-Reply-To: <275176@nixpkgs.nixlore.dev>
References: <275176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275176#issuecomment-1932266161
X-GitHub-Login: awarrenlove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, sorry for the delay. As it stands, this extension cannot build against PHP 8.3, even with the newer version. However, this appears to be a fault of the build process somehow, not of the extension code itself. Hopefully you can help me understand why this is happening so I can fix it as part of this PR (or another if that's preferable).

Basically, it looks like the preprocessing step is not executing with the context of PHP 8.3, but with an earlier version. There is a version check at https://github.com/swoole/swoole-src/blob/master/ext-src/php_swoole_private.h#L962 to use one function call if less than 8.3, and the other if >= 8.3, since apparently PHP introduced a breaking change with that function in 8.3. I can confirm that in `php_version.h` the variable is set to at least 80300 with `#define PHP_VERSION_ID 80302`, but the error I see indicates it's picking the wrong path in that `#if`, as I'm seeing this error.
```
/private/tmp/nix-build-php-swoole-5.1.1.drv-0/source/ext-src/php_swoole_private.h:927:9: error: no matching function for call to 'php_url_encode_hash_ex'
        php_url_encode_hash_ex(HASH_OF(zdata), formstr, NULL, 0, NULL, 0, NULL, 0, NULL, NULL, (int) PHP_QUERY_RFC1738);
```
which shows the function signature with more parameters (i.e. the one in the < 80300 path), rather than the correct one in the else path. Do you have ideas why this could be happening?
