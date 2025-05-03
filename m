From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.oidc: init at 0.2.0
Date: Sat, 03 May 2025 14:16:06 +0000
Message-ID: <403751.c2848646261@nixpkgs.nixlore.dev>
In-Reply-To: <403751@nixpkgs.nixlore.dev>
References: <403751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403751#issuecomment-2848646261
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `astring` library may end up by accident as a build input (from the `junit_alcotest` test input), but it is not propagated:

~~~
$ ocamlfind query -r oidc
ocamlfind: Package `astring' not found - required by `jose'
~~~
