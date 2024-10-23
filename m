From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.NetSNMP: add patch to support modern SHA algorithms for authentication
Date: Wed, 23 Oct 2024 17:54:39 +0000
Message-ID: <349861.r2389624846@nixpkgs.nixlore.dev>
In-Reply-To: <349861@nixpkgs.nixlore.dev>
References: <349861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349861#pullrequestreview-2389624846
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The dependencies for Net::SNMP should be updated, `DigestHMAC` is needed for `Digest::HMAC_MD5`. 

The other additions seem to be required by the failing test suite (although I didn't look at the failing tests in detail).

```
propagatedBuildInputs = [ CryptDES CryptRijndael DigestHMAC  DigestSHA1 Socket6 ];
```
