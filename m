From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: support multi-char separators in concatStringsSep
Date: Mon, 09 Dec 2024 17:35:17 +0000
Message-ID: <360466.c2528839737@nixpkgs.nixlore.dev>
In-Reply-To: <360466@nixpkgs.nixlore.dev>
References: <360466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360466#issuecomment-2528839737
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the concatStringsSep function is dumped in `get-env.sh` with `type`. This dumps the record separator as a literal character and not encoded - even though we have it encoded in our source.

Consider:

```
bash-5.2$ function test() {
> local IFS=$'\036'
> }
bash-5.2$ type test
test is a function
test ()
{
    local IFS=''
}
```

I can't actually see that record separator on my screen, but when I dump the output to a file and open it with my editor, it's there - unencoded.

But also consider this:

```
bash-5.2$ function test2() {
> local IFS="$(printf '\036')"
> }
bash-5.2$ type test2
test2 is a function
test2 ()
{
    local IFS="$(printf '\036')"
}
bash-5.2$ [ "$(printf '\036')" == $'\036' ]; echo same
same
```

Thus we can use `printf` to print the encoded character - and this should not affect the dump.

I can prepare a PR later.
