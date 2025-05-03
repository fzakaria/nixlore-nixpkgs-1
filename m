From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnop: init at 0-unstable-2022-09-04
Date: Sat, 03 May 2025 12:03:40 +0000
Message-ID: <393017.c2848594000@nixpkgs.nixlore.dev>
In-Reply-To: <393017@nixpkgs.nixlore.dev>
References: <393017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393017#issuecomment-2848594000
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the `clang` generates error when encountering templates, will look into the fix:
```
include/nop/types/variant.h:242:34: error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
  242 |     index_ = value_.NOP_TEMPLATE Construct(std::forward<Args>(args)...);
      |                                  ^
include/nop/types/variant.h:259:30: error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
  259 |     if (!value_.NOP_TEMPLATE Assign(TypeTag<T>{}, index_, std::forward<U>(value))) {
      |                              ^
include/nop/types/variant.h:266:30: error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
  266 |     if (!value_.NOP_TEMPLATE Assign(index_, std::forward<T>(value))) {
```
