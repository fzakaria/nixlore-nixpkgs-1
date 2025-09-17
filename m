From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Wed, 17 Sep 2025 11:57:06 +0000
Message-ID: <421125.c3302648016@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3302648016
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It feels like a mistake to me to infer `pkg.meta.identifiers.purl` from `pkg.src.meta.identifiers.purl` because then we lose the ability to describe a vulnerability is fixed. Which is important with the introduction of the nixpkgs vulnerability tracker.

i.e. I'd prefer to have an SBOM of the following shape:

```json
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.6",
  "version": 3,
  "components": [
    {
      "type": "library",
      "bom-ref": "/nix/store/XXXX-boto3-2.1.1.drv",
      "name": "boto3",
      "version": "2.1.1",
      "purl": "pkg:nix/boto3@2.1.1",
      "pedigree": {
        "ancestors": [{ "bom-ref": "/nix/store/YYYY-boto3-2.1.1.tar.gz.drv" }],
      }
    },
    {
      "type": "file",
      "bom-ref": "/nix/store/YYYY-boto3-2.1.1.tar.gz.drv",
      "name": "boto3",
      "version": "2.1.1",
      "purl": "pkg:pypi/boto3@2.1.1"
    }
  ],
  "dependencies": [
    {
      "ref": "/nix/store/XXXX-boto3-2.1.1.drv",
      "dependsOn": ["/nix/store/YYYY-boto3-2.1.1.tar.gz.drv"]
    }
  ]
}
```

Then if we update nixpkgs to fix the dangerous hypothetical CVE `CVE-2025-1337` we can then have a new SBOM that still points to the same pypi; but notes that the nix packages version fixes it:


```json
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.6",
  "version": 3,
  "components": [
    {
      "type": "library",
      "bom-ref": "/nix/store/XXXX-boto3-2.1.1-patched.drv",
      "name": "boto3",
      "version": "2.1.1",
      "purl": "pkg:nix/boto3@2.1.1-patched",
      "pedigree": {
        "ancestors": [{ "bom-ref": "/nix/store/YYYY-boto3-2.1.1.tar.gz.drv" }],
        "patches": [
          {
            "type": "unofficial",
            "resolves": [
              {
                "type": "security",
                "id": "CVE-2025-1337",
                "references": [
                  "file:///nix/store/ZZZZ-CVE-2025-1337.patch"
                ]
              }
            ]
          }
        ]
      }
    },
    {
      "type": "file",
      "bom-ref": "/nix/store/YYYY-boto3-2.1.1.tar.gz.drv",
      "name": "boto3",
      "version": "2.1.1",
      "purl": "pkg:pypi/boto3@2.1.1"
    }
  ],
  "dependencies": [
    {
      "ref": "/nix/store/XXXX-boto3-2.1.1-patched.drv",
      "dependsOn": ["/nix/store/YYYY-boto3-2.1.1.tar.gz.drv"]
    }
  ],
  "vulnerabilities": [
    {
      "id": "CVE-2025-1337",
      "source": { "name": "CVE" },
      "affects": [{ "ref": "/nix/store/XXXX-boto3-2.1.1-patched.drv" }],
      "analysis": {
        "state": "resolved_with_pedigree"
      }
    }
  ]
}
```


The nixpkgs vulnerability tracker would ideally produce these kind of VEX documents.


I think this would work fine? Vulnerability scanners would pick up that you are depending on `pkg:pypi/boto3@2.1.1` and report you as vulnerable. You then merge this with the VEX that nixpkgs security vulnerability tracker produces and then find out that `pkg:nix/boto3@2.1.1-patched` is unaffected even though it depends on vulnerable `pkg:pypi/boto3@2.1.1`
