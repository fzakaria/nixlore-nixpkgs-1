From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nchat: enable whatsapp module
Date: Sat, 04 Jan 2025 18:52:33 +0000
Message-ID: <370927.rc1903138873@nixpkgs.nixlore.dev>
In-Reply-To: <370927.rc1903138773@nixpkgs.nixlore.dev>
References: <370927@nixpkgs.nixlore.dev> <370927.rc1903138773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370927#discussion_r1903138873
X-GitHub-Login: srd424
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

Yeah, I wasn't sure what was preferred, and tbh I'm sufficiently nix-inexperienced that I was c&p from places. I can definitely have a go at reworking it, but can't promise a timescale :(
