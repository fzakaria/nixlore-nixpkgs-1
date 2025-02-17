From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strip-nondeterminism: doesn't work without setting the type
Date: Mon, 17 Feb 2025 17:28:42 +0000
Message-ID: <382824.c2663729583@nixpkgs.nixlore.dev>
In-Reply-To: <382824@nixpkgs.nixlore.dev>
References: <382824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382824#issuecomment-2663729583
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, this problem is much more weirder than I thought. Here is a test case where it doesn't work correctly

```nix
{
  runCommand,
  zip,
  unzip,
  strip-nondeterminism,
  gopass,

}:

runCommand "test"
  {
    buildInputs = [
      zip
      unzip
      strip-nondeterminism
    ];
  }
  ''
    mkdir -p $out
    cp -r ${gopass}/bin .
    zip $out/test.zip -r bin
    zipinfo $out/test.zip
    strip-nondeterminism -v $out/test.zip
    zipinfo $out/test.zip
    strip-nondeterminism -v --type zip $out/test.zip
    zipinfo $out/test.zip
  ''
```

but if I replace gopass with, e.g., zip to create a different zip file it works without setting the file type. I guess the filetype is not detected correctly sometimes. So maybe this is caused by an update of file?
