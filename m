From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The cause of reproducibility problem of bazel build in jaxlib
Date: Sun, 23 Jun 2024 10:47:40 +0000
Message-ID: <321920.c2184940546@nixpkgs.nixlore.dev>
In-Reply-To: <321920@nixpkgs.nixlore.dev>
References: <321920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321920#issuecomment-2184940546
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For #296737 , when it first happened, @ConnorBaker and I managed to reproduce it and point out that the difference in hash was due to:
```
Files this/external/go_sdk/versions.json and other/external/go_sdk/versions.json differ
```
This was the diff in the tar file:
```
339C 1240: 7B 0A 20 20 20 20 22 66  69 6C 65 6E 61 6D 65 22  {.    "f ilename"                                                           
339C 1250: 3A 20 22 67 6F 31 2E 32  32 2E 31 2E 73 72 63 2E  : "go1.2 2.1.src.                                                           
339C 1260: 74 61 72 2E 67 7A 22 2C  0A 20 20 20 20 22 6F 73  tar.gz", .    "os                                                           
339C 1270: 22 3A 20 22 22 2C 0A 20  20 20 20 22 61 72 63 68  ": "",.     "arch                                                           
339C 1280: 22 3A 20 22 22 2C 0A 20  20 20 20 22 76 65 72 73  ": "",.     "vers                                                           
339C 1290: 69 6F 6E 22 3A 20 22 67  6F 31 2E 32 32 2E 31 22  ion": "g o1.22.1"
```
vs
```
339C 1250: 3A 20 22 67 6F 31 2E 32  32 2E 30 2E 73 72 63 2E  : "go1.2 2.0.src.                                                           
339C 1260: 74 61 72 2E 67 7A 22 2C  0A 20 20 20 20 22 6F 73  tar.gz", .    "os                                                           
339C 1270: 22 3A 20 22 22 2C 0A 20  20 20 20 22 61 72 63 68  ": "",.     "arch                                                           
339C 1280: 22 3A 20 22 22 2C 0A 20  20 20 20 22 76 65 72 73  ": "",.     "vers                                                           
339C 1290: 69 6F 6E 22 3A 20 22 67  6F 31 2E 32 32 2E 30 22  ion": "g o1.22.0"                                                           
339C 12A0: 2C 0A 20 20 20 20 22 73  68 61 32 35 36 22 3A 20  ,.    "s ha256":  
```

That file is fetched from an endpoint via: https://github.com/bazelbuild/rules_go/blob/master/go/private/sdk.bzl#L86-L87
I'm not sure why that file would change, but maybe the sdk versions released across the globe are not identical all at the same time. A solution could be to make it more reproducible by storing a fixed version of that file.
