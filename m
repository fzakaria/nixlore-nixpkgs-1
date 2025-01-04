From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nchat: enable whatsapp module
Date: Sat, 04 Jan 2025 18:50:29 +0000
Message-ID: <370927.rc1903138773@nixpkgs.nixlore.dev>
In-Reply-To: <370927.patch.9308a1c1deb0@nixpkgs.nixlore.dev>
References: <370927@nixpkgs.nixlore.dev> <370927.patch.9308a1c1deb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370927#discussion_r1903138773
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/nchat/package.nix b/pkgs/by-name/nc/nchat/package.nix
> @@ -24,16 +24,56 @@ stdenv.mkDerivation rec {
> [...]
> +    "set(GO_LIBRARIES ${libcgowm}/libcgowm.a)${nl}target_include_directories(wmchat PRIVATE ${libcgowm})"
> +
> +    substituteInPlace lib/wmchat/CMakeLists.txt \
> +      --replace-fail "target_link_libraries(wmchat PUBLIC ref-cgowm ncutil \''${GO_LIBRARIES})" \
> +      "target_link_libraries(wmchat PUBLIC ${libcgowm}/libcgowm.a ncutil \''${GO_LIBRARIES})"
> +
> +    substituteInPlace lib/wmchat/CMakeLists.txt \
> +      --replace-fail "add_dependencies(wmchat ref-cgowm)" "#add_dependencies(wmchat ref-cgowm)"

What about using a patch instead of substitutes? It's easier to maintain in this case.
