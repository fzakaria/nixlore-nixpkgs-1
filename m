From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: make pattern of strMatching accessible
Date: Wed, 23 Oct 2024 09:53:18 +0000
Message-ID: <350467.c2431564358@nixpkgs.nixlore.dev>
In-Reply-To: <350467@nixpkgs.nixlore.dev>
References: <350467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350467#issuecomment-2431564358
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil. I thought that it could make sense to move away from using `wrapped` in `defaultFunctor` entirely, for all types.

Instead using only `payload` with `payload.wrapped` beeing the new convention for wrapped.
I hoped this could reduce technical complexity as shown:

```nix
# Example for 'types.attrsOf'
functor = (defaultFunctor name) // {
       # These could be defaults for composed types.
        payload.wrapped = elemType;
        type = payload: attrsOf payload.wrapped;
        binOp = lhs: rhs: { 
           wrapped = lhs.wrapped.typeMerge rhs.wrapped.functor; 
           # Place for other payload merging, no need to decide between .wrapped and .payload. (see attrsWith, which uses both)
         };
      };
      
 ```
 
 Once all types use `payload` exclusively. This reduces complexity in the typeMerging functions.
 Because `payload` can include all of `wrapped` functionallity as well, and is extensible for type specific additional attributes.
 For example:
 
 -  `attrsWith` has `placeholder`
 - `strMatching` has `pattern`
 - `separatedString` has `sep`
 - `attrTag` has `tags`
 ...
 
 ```
   defaultTypeMerge = f: f':
    let
        payload = f.binOp f.payload f'.payload;
    in
    # cannot merge different types
    if f.name != f'.name
       then null
    # simple types
    else if  (f.payload == null && f'.payload == null)
       then f.type
    # all other types
    else if (f.payload != null && f'.payload != null)
       then f.type payload
    else null;
  ```
