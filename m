From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Tue, 14 May 2024 19:48:23 +0000
Message-ID: <311299.rc1600566477@nixpkgs.nixlore.dev>
In-Reply-To: <311299.patch.083f211783ca@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.patch.083f211783ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1600566477
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
> @@ -146,6 +146,27 @@ have a predefined type and string generator already declared under
> [...]
> +    The `lib` attribute contains functions to be used in settings, for
> +    generating special PHP values:
> +
> +    `mkRaw phpCode`
> +
> +    :   Outputs the given string as raw PHP code
> +
> +    `mkMixedArray list set`

Is this used by anything? In my experience, such lists are ugly and confusing:

```php
php > var_dump(['a' => 'a', 'first']);
array(2) {
  ["a"]=>
  string(1) "a"
  [0]=>
  string(5) "first"
}
php > var_dump(['1' => 'second', 'a' => 'a', 'first']);
array(3) {
  [1]=>
  string(6) "second"
  ["a"]=>
  string(1) "a"
  [2]=>
  string(5) "first"
}
php > var_dump(['first', '1' => 'second', 'a' => 'a', 'first']);
array(4) {
  [0]=>
  string(5) "first"
  [1]=>
  string(6) "second"
  ["a"]=>
  string(1) "a"
  [2]=>
  string(5) "first"
}
```
