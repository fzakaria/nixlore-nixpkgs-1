From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: add playwright version
Date: Fri, 15 Nov 2024 19:13:45 +0000
Message-ID: <354796.c2479751723@nixpkgs.nixlore.dev>
In-Reply-To: <354796@nixpkgs.nixlore.dev>
References: <354796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354796#issuecomment-2479751723
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was there supposed to be in `input` for this? I see some other packages use code like:

```nix
, extras ? [ "hjson" "json5" "toml" "xml" "yaml" ]
...
  propagatedBuildInputs = with python3.pkgs; [
    ...
  ] ++ lib.attrVals extras optional-dependencies;
...
optional-dependencies = with python3.pkgs; {
    hjson = [ hjson ];
    json5 = [ json5 ];
    toml = [ toml ];
    xml = [ xmltodict ];
    yaml = [ pyyaml ];
  };
```

(That's from https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ji/jinja2-cli/package.nix)
