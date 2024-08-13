From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Tue, 13 Aug 2024 12:53:21 +0000
Message-ID: <334286.c2286193870@nixpkgs.nixlore.dev>
In-Reply-To: <334286@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#issuecomment-2286193870
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This version has at least two known security vulnerabilities around creating PKCS#12 bundles ([CVE-2024-26130](https://github.com/advisories/GHSA-6vqw-3v5j-54x4)) and when loading PKCS#7 bundles ([CVE-2023-49083](https://github.com/advisories/GHSA-jfhm-5ghh-2f97)).

The commit I pushed (and the code in nixpkgs before this PR) already has a backported fix for one of them:

```nix
  patches = [
    # Fix https://nvd.nist.gov/vuln/detail/CVE-2023-49083 which has no upstream backport.
    # See https://github.com/pyca/cryptography/commit/f09c261ca10a31fe41b1262306db7f8f1da0e48a#diff-f5134bf8f3cf0a5cc8601df55e50697acc866c603a38caff98802bd8e17976c5R1893
    ./python-cryptography-Cherry-pick-fix-for-CVE-2023-49083-on-cryptography-40.patch
  ];
```

I will try to patch the other one also.

> Maybe we should slap `knownVulnerabilities` on it until we can get Ceph working with a version that isn’t known‐insecure. (Though I guess if Ceph doesn’t exercise any of that functionality it should probably be fine if we move it so that it’s internal to the Ceph package and not exposed as an attribute.)

These sounds like good alternative options in case the fix can't be backported.

> Or migrate to Ceph 19.1.x (19.2.0 would be the final release), as [Ubuntu and Fedora](https://repology.org/project/ceph/versions) have done it.

That would be way above my (and my org's) risk tolerance -- I imagine it is the same for many other industrial Ceph users (as loss of data in our Ceph storage cluster would be devastating).

I would only upgrade to a new Ceph version when it's fully released and the release and upgrade notes are certain to contain all important points.
