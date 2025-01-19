From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibcLocales: `i18n.supportedLocales = [ "all" ];` does not install all locales
Date: Sun, 19 Jan 2025 15:22:13 +0000
Message-ID: <374986.c2600907076@nixpkgs.nixlore.dev>
In-Reply-To: <374986@nixpkgs.nixlore.dev>
References: <374986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374986#issuecomment-2600907076
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce in this NixOS tests:

```nix
import ./make-test-python.nix (
  { pkgs, ... }:
  let
    nodeName = "machine";
  in
  {
    name = "localectl-locale-list";

    nodes.${nodeName} =
      {
        config,
        pkgs,
        options,
        ...
      }:
      {
        i18n.supportedLocales = [ "all" ];
      };

    testScript = ''
      start_all()

      expected_locale_list = """C.UTF-8
      en_US.UTF-8
      nb_NO.UTF-8
      """

      actual_locale_list = ${nodeName}.succeed("locale --all-locales")

      assert (
          expected_locale_list == actual_locale_list
      ), f"Expected locale list\n{expected_locale_list}\n, but got\n{actual_locale_list}"
    '';
  }
)
```

I assume there must be some interaction with other configuration.
