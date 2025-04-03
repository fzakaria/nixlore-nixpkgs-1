From: "idursun" <idursun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.7.2 -> 0.8.2
Date: Thu, 03 Apr 2025 16:01:58 +0000
Message-ID: <395559.c2776277435@nixpkgs.nixlore.dev>
In-Reply-To: <395559@nixpkgs.nixlore.dev>
References: <395559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395559#issuecomment-2776277435
X-GitHub-Login: idursun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks, regarding the version info printing `(devel)`, it only happens if the version value is not passed as a linker flag when building it (e.g. development builds)

I am [setting it in the release workflow](https://github.com/idursun/jjui/blob/e38cb6478292690bbc13c9a35bf73e38607f2582/.github/workflows/release.yml#L42) like so
```
go build -ldflags="-X 'main.Version=$VERSION'" -o release/jjui-$VERSION-${{ matrix.os }}-${{ matrix.arch }}${{matrix.extension}} cmd/jjui/main.go
```

I don't know the nix equivalent of this though.
