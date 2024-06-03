From: "thomask77" <thomask77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sieve (dovecot/pigeonhole) script fails after updating
Date: Mon, 03 Jun 2024 11:44:15 +0000
Message-ID: <286859.c2144984404@nixpkgs.nixlore.dev>
In-Reply-To: <286859@nixpkgs.nixlore.dev>
References: <286859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286859#issuecomment-2144984404
X-GitHub-Login: thomask77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jeschmidt can you please re-open the bug?

At the moment, if the sieve.extensions option is not set, the module will emit `sieve_extensions ='.

This will disable *all* extensions, including dovecot's defaults.

In fact, it's enough to enable any extension in sieve.extension - in your case "copy" would have had the same effect as "fileinto". If anything is set, the module will emit "sieve_extensions = +copy": _it's keeping the defaults and adds copy_.

The correct bug fix would be either:
* Add all of dovecot's defaults as a default for the option
* .. or don't emit the sieve_extensions line if sieve.extensions is empty.

@RaitoBezarius: Can you have a look? You seem to have introduced those lines in the module.
