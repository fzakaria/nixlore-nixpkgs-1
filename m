From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apptainer, singularity: format Nix expression according to Nix RFC 166
Date: Thu, 25 Apr 2024 13:02:39 +0000
Message-ID: <306656.c2077130080@nixpkgs.nixlore.dev>
In-Reply-To: <306656@nixpkgs.nixlore.dev>
References: <306656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306656#issuecomment-2077130080
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The new revision doesn't include any manual edits, it's a fully automated reformatting.

Yes.

> The custom nixfmt patches will eventually make their way into nixpkgs' nixfmt-rfc-style package?

I manipulate the formatting result by adding comments to the Nix code. The formatter is fetched unmodified from the master branch of NixOS/nixfmt.

For example,

```nix
{
  foo = [
    "aaaa"
    "bbbb"
  ]
  ++ lib.optional true "cccc"
  ++ lib.optional true "dddd";
}
```

formats to

```nix
{
  foo = [
    "aaaa"
    "bbbb"
  ] ++ lib.optional true "cccc"  ++ lib.optional true "dddd";
}
```

while

```nix
{
  foo = [
    "aaaa"
    "bbbb"
  ]
  # Optional dependencies
  ++ lib.optional true "cccc"
  ++ lib.optional true "dddd";
}
```

formats to

```nix
{
  foo =
    [
      "aaaa"
      "bbbb"
    ]
    # Optional dependencies
    ++ lib.optional true "cccc" 
    ++ lib.optional true "dddd";
}
```
