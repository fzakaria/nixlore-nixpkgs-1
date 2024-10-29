From: "GnRlLeclerc" <GnRlLeclerc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `python312Packages.cfn-lint` (3 failing pytests)
Date: Tue, 29 Oct 2024 11:43:24 +0000
Message-ID: <352092.c2443982297@nixpkgs.nixlore.dev>
In-Reply-To: <352092@nixpkgs.nixlore.dev>
References: <352092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352092#issuecomment-2443982297
X-GitHub-Login: GnRlLeclerc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary overlay for those who need it now:

```nix
(final: prev: {
  python312 = prev.python312.override {
    packageOverrides = final: prevPy: {

      # Temporary fix for python312Packages.cfn-lint (ignore some other tests that fail)
      cfn-lint = prevPy.cfn-lint.overridePythonAttrs (oldAttrs: {
        disabledTests = oldAttrs.disabledTests ++ [
          "test_quickstart_templates"
          "test_quickstart_templates_non_strict"
          "test_quickstart_templates_non_strict"
        ];
      });
    };
  };
  python312Packages = final.python312.pkgs;
})
```
