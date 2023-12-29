From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mapnik: unstable-2022-10-18 -> unstable-2023-11-28
Date: Fri, 29 Dec 2023 09:50:00 +0000
Message-ID: <277128.c1871888119@nixpkgs.nixlore.dev>
In-Reply-To: <277128@nixpkgs.nixlore.dev>
References: <277128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277128#issuecomment-1871888119
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it has anything to do with adding boost to `propagatedBuildInputs`. I get errors like
```
src/mapnik_enumeration.hpp:71:20: error: invalid ‘static_cast’ from type ‘const mapnik::enumeration<mapnik::gamma_method_enum, mapnik::gamma_method_e_to_string, mapnik::gamma_method_e_from_string, mapnik::gamma_method_e_lookup>’ to type ‘long int’
   71 |                 ,  static_cast<long>( v ));
      |                    ^~~~~~~~~~~~~~~~~~~~~~
```
and
```
src/mapnik_enumeration.hpp:71:20: error: invalid ‘static_cast’ from type ‘const mapnik::enumeration<mapnik::gamma_method_enum, mapnik::gamma_method_e_to_string, mapnik::gamma_method_e_from_string, mapnik::gamma_method_e_lookup>’ to type ‘long int’
   71 |                 ,  static_cast<long>( v ));
      |                    ^~~~~~~~~~~~~~~~~~~~~~
```
I think python-mapnik is simply not yet compatible with recent versions of mapnik.
I suggest you open an upstream issue and mark python-mapnik broken.
