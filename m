From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: bend
Date: Fri, 17 May 2024 21:53:43 +0000
Message-ID: <312527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312527
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Bend is a massively parallel, high-level programming language.

**Metadata**

* homepage URL: https://github.com/HigherOrderCO/bend
* source URL: https://github.com/HigherOrderCO/bend
* license: apache 2.0
* platforms: unix, linux, darwin

---

was able to get it compiling with this:

```nix
pkgs.rustPlatform.buildRustPackage rec {
  pname = "bend";
  version = "0.2.7";

  src = pkgs.fetchFromGitHub {
    owner = "higherorderco";
    repo = pname;
    rev = version;
    hash = "sha256-yQI+p3PT1Czruc8+OZ/lZLAkBjkchkRw/OoGCYxHTDY=";
  };

  # NOTE: broken tests - something with hvm calls
  doCheck = false;

  cargoHash = "sha256-YPPBtgxqfoKnGb77m/CUYQ7+vVgL5MHhJ8I3TQ1rqK8=";

  buildInputs = [ pkgs.hvm ];

  RUSTC_BOOTSTRAP = true;

  meta = {
    description = "A massively parallel, high-level programming language";
    homepage = "https://github.com/HigherOrderCO/bend";
    license = pkgs.lib.licenses.asl20;
  };
};
```

but when i run it like `bend run tmp.bend` (tmp.bend exists) i get this:

```
Errors:
While running hvm: No such file or directory (os error 2)
```

thought the hvm build input would fix that but no

hopefully im just being stupid somehow

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312527
