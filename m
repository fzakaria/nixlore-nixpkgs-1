From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: introduce genJqStructuredSecretsReplacementSnippet, deprecate genJqSecretsReplacementSnippet
Date: Sun, 07 Jul 2024 06:33:29 +0000
Message-ID: <324955.c2212341633@nixpkgs.nixlore.dev>
In-Reply-To: <324955@nixpkgs.nixlore.dev>
References: <324955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324955#issuecomment-2212341633
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A better user interface should allow users to choose whether the secret is JSON or string for every single secret.

A demo: <https://github.com/NixOS/nixpkgs/compare/master...linyinfeng:nixpkgs:json-secrets>.
```nix
# demo.nix
let
  demoNixpkgs = fetchTarball "https://github.com/linyinfeng/nixpkgs/archive/refs/heads/json-secrets.zip";
  pkgs = import demoNixpkgs {};
  inherit (pkgs) lib;
  utils = import "${demoNixpkgs}/nixos/lib/utils.nix" {
    inherit lib pkgs;
    config = null;
  };
in
utils.genJqSecretsReplacementSnippet {
  example = [
    {
      irrelevant = "not interesting";
    }
    {
      ignored = "ignored attr";
      relevant = {
        secretString1 = {
          _secret = "/path/to/secret-quote-1";
        };
        secretString2 = {
          _secret = "/path/to/secret-quote-2";
          quote = true; # or some other attribute name
        };
        secretJson = {
          _secret = "/path/to/secret-json";
          quote = false; # or some other attribute name
        };
      };
    }
  ];
} "/path/to/output.json"
```
```console
$ nix eval --file ./demo.nix --impure --raw
if [[ -h '/path/to/output.json' ]]; then
  rm '/path/to/output.json'
fi

inherit_errexit_enabled=0
shopt -pq inherit_errexit && inherit_errexit_enabled=1
shopt -s inherit_errexit
secret1=$(<'/path/to/secret-json')
export secret1

secret2=$(<'/path/to/secret-quote-1')
export secret2

secret3=$(<'/path/to/secret-quote-2')
export secret3

/nix/store/axpqa3f5l63mc38h11x1gc5cykw8bn5i-jq-1.7.1-bin/bin/jq >'/path/to/output.json' '."example"[1]."relevant"."secretJson" = ($ENV.secret1 | fromjson) | ."example"[1]."relevant"."secretString1" = ($ENV.secret2) | ."example"[1]."relevant"."secretString2" = ($ENV.secret3)' <<'EOF'
{"example":[{"irrelevant":"not interesting"},{"ignored":"ignored attr","relevant":{"secretJson":{"_secret":"/path/to/secret-json","quote":false},"secretString1":{"_secret":"/path/to/secret-quote-1"},"secretString2":{"_secret":"/path/to/secret-quote-2","quote":true}}}]}
EOF
(( ! $inherit_errexit_enabled )) && shopt -u inherit_errexit
```
