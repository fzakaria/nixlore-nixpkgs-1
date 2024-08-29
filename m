From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli-extensions: Expose `mkAzExtension`
Date: Thu, 29 Aug 2024 08:02:24 +0000
Message-ID: <326519.c2316961882@nixpkgs.nixlore.dev>
In-Reply-To: <326519@nixpkgs.nixlore.dev>
References: <326519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326519#issuecomment-2316961882
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about this again, actually there isn't much magic about `mkAzExtension`. I'd assume that `.meta` isn't widely used outside of nixpkgs, so packaging an extension that isn't available in nixpkgs is as easy as 

```nix
myExt = python3.pkgs.buildPythonPackage {
    pname = "";
    version = "";
    format = "wheel";
    src = fetchurl {
        url = "";
        sha256 = "";
    }
}
```

You can just put that into `azure-cli.withExtensions [ myExt ]` and it will work as expected.
