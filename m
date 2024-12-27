From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: relax flit_core version pin
Date: Fri, 27 Dec 2024 13:51:14 +0000
Message-ID: <367979.c2563721856@nixpkgs.nixlore.dev>
In-Reply-To: <367979@nixpkgs.nixlore.dev>
References: <367979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367979#issuecomment-2563721856
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xiaoxiangmoe my override looks like this, which seems to work
```
    (prev.awscli2.overrideAttrs (old: {
      postPatch =
        old.postPatch
        + ''
          substituteInPlace pyproject.toml \
            --replace-fail 'flit_core>=3.7.1,<3.9.1' 'flit_core>=3.7.1'
        '';
    }))
```
don't have an aarch64-darwin to compare, but per above comments this PR seems to build -- as the error seems unrelated, would recommend confirming awscli2 from an earlier nixpkgs commit or 24.11 still works for you.
