From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: openblack
Date: Mon, 18 Nov 2024 18:42:41 +0000
Message-ID: <341859.c2483839015@nixpkgs.nixlore.dev>
In-Reply-To: <341859@nixpkgs.nixlore.dev>
References: <341859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341859#issuecomment-2483839015
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried packaging this but then I ran into a roadblock. I'm not sure how upstream manages to compile this with their CI, but I've changed multiple versions of GCC and Clang and it just doesn't want to work:
```console
openblack> /build/source/apps/l3dtool/tiny_gltf.h:7569:45: error: no matching conversion for functional-style cast from 'const bool' to 'detail::json' (aka 'basic_json<>')
openblack>     detail::JsonAddMember(o, "doubleSided", detail::json(material.doubleSided));
```
Feel free to take [the (partial) derivation](https://gist.github.com/pluiedev/e5b96244e444ef5e6fb2271c560575f5) though.
