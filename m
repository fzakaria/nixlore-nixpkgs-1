From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.network: ipv6 type, mkNetworkingOption and lib documentation
Date: Sat, 13 Jul 2024 12:56:24 +0000
Message-ID: <326765.c2226891061@nixpkgs.nixlore.dev>
In-Reply-To: <326765@nixpkgs.nixlore.dev>
References: <326765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326765#issuecomment-2226891061
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aloop Yes, you understand the code correctly. The problem with counting a string as an ipv6 module type is that we'll need to parse it again and again for each operation. Parsing once and then passing the attrset with internal representation to functions looks better in *my* opinion.

Current approach:
```nix
addr = ipv6.fromString "::1/32";
# User already has some basic information like
addr.prefixLength
add.addressCidr
addr.address # To print without prefix length

nextAddr = ipv6.nextAddress addr;
firstAddr   ipv6.firstAddress addr;
# User already has some basic information about these values and
# don't need to call aditional functions to convert them to string.
```

Using string as an ipv6 type:
```nix
addr = "::1/32";
# What should the result look like? Do I need to specify the length
# of the subnet or not?
nextAddr = ipv6.nextAddress addr;
# We need to create a separate API to format the
# string as desired by the user. Whereas with the above solution this
# information is already provided.
nextAddrStr = ipv6.toStringCidr nextAddr;
firstAddr = ipv6.firstAddress addr; # And we parse again.
```

I tried to explain as much as I could) idk if my intention is clear. While I'm not saying my decision is the right one, if everyone else prefers others, I'll still have to change it.

Is it a good idea to create another type like `ipv6AddrLike` that contains valid ipv6 strings? So under the hood modules will implicitly call `fromString` (it won't panic because we will use the `check` function for the type).
