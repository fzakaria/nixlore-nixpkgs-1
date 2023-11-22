From: "jcf" <jcf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clj-kondo attempting to access graalvm-ce
Date: Wed, 22 Nov 2023 16:36:30 +0000
Message-ID: <269029.c1823106643@nixpkgs.nixlore.dev>
In-Reply-To: <269029@nixpkgs.nixlore.dev>
References: <269029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269029#issuecomment-1823106643
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada would it be enough to add the following to the clj-kondo package?

``` nix
postInstall = ''
  remove-references-to -t ${graalvmDrv} $out/bin/${executable}
'';
```
