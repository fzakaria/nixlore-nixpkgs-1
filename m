From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hatch
Date: Wed, 14 Aug 2024 14:45:19 +0000
Message-ID: <308121.c2289017641@nixpkgs.nixlore.dev>
In-Reply-To: <308121@nixpkgs.nixlore.dev>
References: <308121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308121#issuecomment-2289017641
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can use something like this for now:
```nix
  environment.systemPackages = {
    (hatch.overrideAttrs (prev: {
      disabledTests = prev.disabledTests ++ [
        "test_field_readme"
        "test_field_string"
        "test_field_complex"
        "test_plugin_dependencies_unmet"
      ];
    }))
  };
```
(for hatch 1.9.7. for 1.12.0, you'd need to disable more tests, but going by the sheer amount of failing tests, there seems to be a more systematic problem with that version)
