From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tidalapi: fix build error; python3Packages.mpegdash: init at 0.4.0
Date: Fri, 10 May 2024 00:27:53 +0000
Message-ID: <310439.rc1596123564@nixpkgs.nixlore.dev>
In-Reply-To: <310439.patch.24dcde46bfbb@nixpkgs.nixlore.dev>
References: <310439@nixpkgs.nixlore.dev> <310439.patch.24dcde46bfbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310439#discussion_r1596123564
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpegdash/default.nix b/pkgs/development/python-modules/mpegdash/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  buildInputs = [ unittestCheckHook ];
> +
> +  # I took the liberty to remove the test case that requires network access
> +  # I think is better to remove a single test than all
> +  preCheck = ''
> +    substituteInPlace tests/test_xmltompd.py \
> +      --replace-warn "def test_xml2mpd_from_url(self):" "def _test_xml2mpd_from_url(self):"
> +  '';

```suggestion
  nativeBuildInputs = [ setuptools ];
  nativeCheckInputs = [ pytestCheckHook ];

  disabledTests = [
    # requires network access
    "test_xml2mpd_from_url"
  ];
```
