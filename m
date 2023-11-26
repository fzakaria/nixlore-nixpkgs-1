From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] perl: 5.38.0 -> 5.38.2, 5.36.1 -> 5.36.3, perl-cross: 1.5 -> 84db4c71
Date: Sun, 26 Nov 2023 08:10:21 +0000
Message-ID: <269996.c1826718126@nixpkgs.nixlore.dev>
In-Reply-To: <269996@nixpkgs.nixlore.dev>
References: <269996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269996#issuecomment-1826718126
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.38.1 was built OK in nixpkgs from [perl-5.38.1.tar.gz](https://www.cpan.org/src/5.0/perl-5.38.1.tar.gz). Is the test failure you're mentioning for the docker images caused by additional checks somehow?

Observing that [perl-5.38.1a.tar.gz](https://www.cpan.org/src/5.0/perl-5.38.1a.tar.gz) contains that META.json change, but not sure if this should be used instead.

I think we should wait merging this until upstream clarifies.


```diff
diff '--color=auto' -ur perl-5.38.1/META.json perl-5.38.1a/META.json
--- perl-5.38.1/META.json	2023-11-21 17:39:32.000000000 +0100
+++ perl-5.38.1a/META.json	2023-11-25 16:44:56.000000000 +0100
@@ -106,7 +106,7 @@
          "vxs.inc"
       ]
    },
-   "release_status" : "testing",
+   "release_status" : "stable",
    "resources" : {
       "bugtracker" : {
          "web" : "https://github.com/Perl/perl5/issues"
@@ -120,5 +120,5 @@
       }
    },
    "version" : "5.038001",
-   "x_serialization_backend" : "JSON::PP version 4.16"
+   "x_serialization_backend" : "JSON::PP version 4.07"
 }
```
