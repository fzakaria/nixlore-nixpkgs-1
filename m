From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.apache-beam: 2.59.0 -> 2.60.0
Date: Sun, 08 Sep 2024 22:41:26 +0000
Message-ID: <299034.c2336848685@nixpkgs.nixlore.dev>
In-Reply-To: <299034@nixpkgs.nixlore.dev>
References: <299034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299034#issuecomment-2336848685
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why, but the build fails when building the wheel:
```
ERROR Missing dependencies:
        grpcio-tools
        protobuf<6.0dev,>=5.26.1
```
Those are supposed to be supplied through `build-system` right ?
- `grpc-io` is, but apparently does not get detected.
- `protobuf` [is not listed among the build dependencies](https://github.com/apache/beam/blob/v2.58.1/sdks/python/pyproject.toml#L21-L38), so why is it needed here ?
