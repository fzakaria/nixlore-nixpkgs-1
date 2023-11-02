From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram --set PERL5LIB is incompatible with perl -T
Date: Thu, 02 Nov 2023 08:00:41 +0000
Message-ID: <263396.c1790241676@nixpkgs.nixlore.dev>
In-Reply-To: <263396@nixpkgs.nixlore.dev>
References: <263396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263396#issuecomment-1790241676
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`perl.withPackages` is also implemented with the `PERL5LIB` environment variable.

The only fix I can think of is to get upstream perl to have another way to configure deps. Then we could use that in `perl.withPackages` at least.

For comparison, `python.withPackages` has this wrapper:

```
makeCWrapper '/nix/store/c3cjxhn73xa5s8fm79w95d0879bijp04-python3-3.10.13/bin/python3' \
    --set 'NIX_PYTHONPREFIX' '/nix/store/x6hnbzyflpsm1hawwkw9ji4l88n4fx6m-python3-3.10.13-env' \
    --set 'NIX_PYTHONEXECUTABLE' '/nix/store/x6hnbzyflpsm1hawwkw9ji4l88n4fx6m-python3-3.10.13-env/bin/python3.10' \
    --set 'NIX_PYTHONPATH' '/nix/store/x6hnbzyflpsm1hawwkw9ji4l88n4fx6m-python3-3.10.13-env/lib/python3.10/site-packages' \
    --set 'PYTHONNOUSERSITE' 'true'
```

So it seems to use nixpkgs specific setup.
