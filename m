From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.textnets: 0.9.3 -> 0.9.4
Date: Thu, 29 Feb 2024 19:51:55 +0000
Message-ID: <291938.c1971850705@nixpkgs.nixlore.dev>
In-Reply-To: <291938@nixpkgs.nixlore.dev>
References: <291938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291938#issuecomment-1971850705
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you all for the review feedback. Exploring the patches under #255262 led me to this fix:

```nix
  preCheck = ''
    python setup.py build_ext --inplace
  '';
```

That removed one source of the UserWarning. The other source was a test that had been flagged as an expected error (see [test_context:294](https://github.com/jboynyc/textnets/blob/c40ed245954035112ca9037e9c6899c8ca6a6224/tests/test_textnets.py#L294) but for a different exception. 

In this case, the warning asks the user to install `textnets[fca]` to use the FCA feature. Since this test was already marked as an expected failure, I felt it was OK to mark it as skipped.
