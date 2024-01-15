From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: fix build for rust v1.75
Date: Mon, 15 Jan 2024 20:23:09 +0000
Message-ID: <281023.c1892728231@nixpkgs.nixlore.dev>
In-Reply-To: <281023@nixpkgs.nixlore.dev>
References: <281023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281023#issuecomment-1892728231
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still fails for me:
```
  Compiling nss_kanidm v1.1.0-rc.15 (/build/source/unix_integration/nss_kanidm)
error[E0277]: a value of type `hashbrown::HashSet<(&SmartString<LazyCompact>, &value::IndexType)>` cannot be built from an iterator over elements of type `&(_, value::IndexType)`
   --> server/lib/src/filter.rs:581:42
    |
581 |         let idxmeta_ref = idxmeta.iter().collect();
    |                                          ^^^^^^^ value of type `hashbrown::HashSet<(&SmartString<LazyCompact>, &value::IndexType)>` cannot be built from `std::iter::Iterator<Item=&(_, value::IndexType)>`
    |
    = help: the trait `FromIterator<&(_, value::IndexType)>` is not implemented for `hashbrown::HashSet<(&SmartString<LazyCompact>, &value::IndexType)>`
    = help: the trait `FromIterator<(&SmartString<LazyCompact>, &value::IndexType)>` is implemented for `hashbrown::HashSet<(&SmartString<LazyCompact>, &value::IndexType)>`
    = help: for that trait implementation, expected `(&SmartString<LazyCompact>, &value::IndexType)`, found `&(_, value::IndexType)`
note: the method call chain might not have had the expected associated types
   --> server/lib/src/filter.rs:581:35
    |
565 |           let idxmeta = vec![
    |  _______________________-
566 | |             (Attribute::Uuid.into(), IndexType::Equality),
567 | |             (Attribute::Uuid.into(), IndexType::Presence),
568 | |             (Attribute::Name.into(), IndexType::Equality),
...   |
578 | |             (Attribute::DirectMemberOf.into(), IndexType::Presence),
579 | |         ];
    | |_________- this expression has type `Vec<(_, IndexType)>`
580 |
581 |           let idxmeta_ref = idxmeta.iter().collect();
    |                                     ^^^^^^ `Iterator::Item` is `&(_, IndexType)` here
note: required by a bound in `std::iter::Iterator::collect`
   --> /build/rustc-1.75.0-src/library/core/src/iter/traits/iterator.rs:2050:5
```
