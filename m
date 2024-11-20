From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: wrong layout order
Date: Wed, 20 Nov 2024 13:42:07 +0000
Message-ID: <357216.c2488620410@nixpkgs.nixlore.dev>
In-Reply-To: <357216@nixpkgs.nixlore.dev>
References: <357216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357216#issuecomment-2488620410
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix maps have no order guarantees

This is essentially what the yaml generator is doing

Nix Map -> builtins.toJSON -> json2yaml

```
λ nix eval --raw --expr 'builtins.toJSON { services = { z = 1; a = 2; b = 3; }; }' | json2yaml
services:
  a: 2
  b: 3
  z: 1
```

Even printing the map inside of nix it shows in alphabetical order

```
λ nix repl
Nix 2.24.9
Type :? for help.
nix-repl> :p { services = { z = 1; a = 2; b = 3; }; }
{
  services = {
    a = 2;
    b = 3;
    z = 1;
  };
}
```

This actually matches JSON and as a result YAML

> An object is an unordered set of name/value pairs. An object begins with {left brace and ends with }right brace. Each name is followed by :colon and the name/value pairs are separated by ,comma.

> JSON is built on two structures:
>
>    A collection of name/value pairs. In various languages, this is realized as an object, record, struct, dictionary, hash table, keyed list, or associative array.
>    An ordered list of values. In most languages, this is realized as an array, vector, list, or sequence.

[ECMA-404 The JSON Data Interchange Standard](https://www.ecma-international.org/publications-and-standards/standards/ecma-404/).
https://www.json.org/json-en.html

---

https://gethomepage.dev/configs/settings/#layout

Their example uses a list not a map

Your broken solution you attempted looks good and uses a list of maps.
The indentation of the generated YAML's `-` bits is ugly but valid

![image](https://github.com/user-attachments/assets/e0165578-9dbc-4b8b-921e-867d39be24d1)

I'm not sure why it completely fails after you do that as the config looks like the example. Seems to reference groups which youve defined in your `services` section

Maybe check the version you're on VS latest. Maybe this is a newer format for the YAML which an old copy doesn't like.
Also check for logs complaining about issues with the yaml you provide
