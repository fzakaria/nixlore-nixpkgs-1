From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: nextcloud-occ no longer works with envvars
Date: Sat, 07 Jun 2025 11:35:28 +0000
Message-ID: <412675.c2952382977@nixpkgs.nixlore.dev>
In-Reply-To: <412675@nixpkgs.nixlore.dev>
References: <412675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412675#issuecomment-2952382977
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Luckily there doesn't seem to be many cases of envvars in occ command, at least a basic grep gives this:

```
> grep -r1 'getenv('
Command/User/ResetPassword.php-         if ($input->getOption('password-from-env')) {
Command/User/ResetPassword.php:                 $password = getenv('OC_PASS');
Command/User/ResetPassword.php-                 if (!$password) {
--
Command/User/AuthTokens/Add.php-                if ($input->getOption('password-from-env')) {
Command/User/AuthTokens/Add.php:                        $password = getenv('NC_PASS') ?? getenv('OC_PASS');
Command/User/AuthTokens/Add.php-                        if (!$password) {
--
Command/User/Add.php-           if ($input->getOption('password-from-env')) {
Command/User/Add.php:                   $password = getenv('OC_PASS');
Command/User/Add.php-
```

So, it's `OC_PASS` and `NC_PASS`, which seems quite minimal :) There are some others outside of the `core` folder, but not too many. 

But another thing that's annoying, is that it's not really intuitive that the command is filtering out the env. The only way to discover it is to inspect the bin, if you think of that.
