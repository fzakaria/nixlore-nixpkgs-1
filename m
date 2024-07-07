From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: introduce genJqStructuredSecretsReplacementSnippet, deprecate genJqSecretsReplacementSnippet
Date: Sun, 07 Jul 2024 05:46:16 +0000
Message-ID: <324955.c2212332060@nixpkgs.nixlore.dev>
In-Reply-To: <324955@nixpkgs.nixlore.dev>
References: <324955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324955#issuecomment-2212332060
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is not an ideal solution since end users can not choose between string or JSON secrets.

A better user interface should allow users to choose whether the secret is JSON or string for every single secret. For example,

```nix
genJqSecretsReplacementSnippet {
  example = [
    {
      irrelevant = "not interesting";
    }
    {
      ignored = "ignored attr";
      relevant = {
        secretString1 = {
          _secret = "/path/to/secret";
        };
        secretString2 = {
          _secret = "/path/to/secret";
          quote = true; # or some other attribute name
        };
        secretJson = {
          _secret = "/path/to/secret";
          quote = false; # or some other attribute name
        };
      };
    }
  ];
} "/path/to/output.json"
```

And, another advantage of this user interface is that it keeps backward compatibility.
