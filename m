From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscap: init at 1.3.10
Date: Sun, 14 Jul 2024 16:35:41 +0000
Message-ID: <326745.rc1677166928@nixpkgs.nixlore.dev>
In-Reply-To: <326745.patch.d5d24af2e06e@nixpkgs.nixlore.dev>
References: <326745@nixpkgs.nixlore.dev> <326745.patch.d5d24af2e06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326745#discussion_r1677166928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +      opendbx
> +    ];
> +
> +  prePatch = ''
> +    substituteInPlace swig/perl/CMakeLists.txt --replace-fail "DESTINATION ''${PERL_VENDORLIB}" "DESTINATION $out/lib''${PERL_VERSION}"
> +    substituteInPlace swig/perl/CMakeLists.txt --replace-fail "DESTINATION ''${PERL_VENDORARCH}" "DESTINATION $out/lib"
> +    substituteInPlace src/common/oscap_pcre.c --replace-fail "#include <pcre2.h>" "#include <${pcre2.dev}/include/pcre2.h>"
> +    substituteInPlace src/common/oscap_pcre.c --replace-fail "#include <pcre.h>" "#include <${pcre.dev}/include/pcre.h>"

```suggestion
    substituteInPlace swig/perl/CMakeLists.txt \
      --replace-fail "DESTINATION ''${PERL_VENDORLIB}" "DESTINATION $out/lib''${PERL_VERSION}" \
      --replace-fail "DESTINATION ''${PERL_VENDORARCH}" "DESTINATION $out/lib"
    substituteInPlace src/common/oscap_pcre.c \
      --replace-fail "#include <pcre2.h>" "#include <${pcre2.dev}/include/pcre2.h>" \
      --replace-fail "#include <pcre.h>" "#include <${pcre.dev}/include/pcre.h>"
```
Why is pcre not properly being added to PATH despite the flags below? This shouldn't then be necessary.
