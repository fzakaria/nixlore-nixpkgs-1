From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet restore fails when building a package with dotnet lockfiles
Date: Mon, 14 Oct 2024 17:47:56 +0000
Message-ID: <347310.c2411885132@nixpkgs.nixlore.dev>
In-Reply-To: <347310@nixpkgs.nixlore.dev>
References: <347310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347310#issuecomment-2411885132
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On latest, I had to add `PATH=${dotnet-sdk_8}/bin:$PATH` to make `nuget-to-nix` to work in `make-deps`.  That was a breaking change to avoid ambiguity in the dotnet CLI being used.

After doing that, I can successfully build the project, but only if I remove `packages.lock.json`.  

It makes sense that package validation could fail when packages are patched by nixpkgs, but 'Argu' doesn't seem to have any (substantial) differences.

For reference, this is what's in project.assets.json after make-deps:

```
  "libraries": {
    "Argu/6.2.4": {
      "sha512": "RuANu8+L1P2HWozmbRXkj6MQGYwP5DL2wdARfBPtRjsLS8TSgwYjOKxMnY5LtjmHLlMBD3u2+MfbAy8xMGg8Qg==",
      "type": "package",
      "path": "argu/6.2.4",
      "files": [
        ".nupkg.metadata",
        ".signature.p7s",
        "argu.6.2.4.nupkg.sha512",
        "argu.nuspec",
        "lib/netstandard2.0/Argu.dll",
        "lib/netstandard2.0/Argu.xml",
        "logo.png"
      ]
    },
```

and in the build:

```
  "libraries": {
    "Argu/6.2.4": {
      "type": "package",
      "path": "argu/6.2.4",
      "files": [
        ".nix-patched",
        ".nupkg.metadata",
        "argu.nuspec",
        "lib/netstandard2.0/Argu.dll",
        "lib/netstandard2.0/Argu.xml",
        "logo.png"
      ]
    },
```
