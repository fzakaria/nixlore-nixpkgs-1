From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Thu, 17 Oct 2024 14:17:16 +0000
Message-ID: <344216.c2419681449@nixpkgs.nixlore.dev>
In-Reply-To: <344216@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#issuecomment-2419681449
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil Was somehow still stuck with the name merging.
Previously `attrsOf` used:

`functor = (defaultFunctor name) // { wrapped = elemType; };`
Note that 
`wrapped = elemType; `

Then in `defaultTypeMerge` we got this pice of code:

```nix
...
    else if (f.wrapped != null && f'.wrapped != null) && (wrapped != null)
       then f.type wrapped
    # value types
    else if (f.payload != null && f'.payload != null) && (payload != null)
       then f.type payload
```

This means if we omit `wrapped` then `f.type`  is called with `payload` and `f.binOp` is executed to merge the name.
But if `wrapped` is omited, the manual wont build. (Not sure why and if this is a bug in the manual, since all other tests pass)

I found a possible solution: To switch the order of `payload` and `wrapped`
not sure if this affects lazyness. All tests where fine, the manual could be built and name merging worked.

```nix
    # value types
    else if (f.payload != null && f'.payload != null) && (payload != null)
       then f.type payload
    # composed types
    else if (f.wrapped != null && f'.wrapped != null) && (wrapped != null)
       then f.type wrapped
```

I also noticed that maybe both `wrapped`  and `payload` should return null if they are null instead of continuing to the next condition branch.


```nix
    # value types
    else if (f.payload != null && f'.payload != null)
       # both f and f' have payload, If merged payload is null we should return null and not try f.type wrapped instead because the merge of payload failed already.
       then 
         if payload != null 
         then f.type payload 
         else null
       
    # composed types
    else if (f.wrapped != null && f'.wrapped != null)
      # same with wrapped
       then          
         if wrapped != null
         then f.type wrapped 
         else null
```
