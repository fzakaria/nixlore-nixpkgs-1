From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.7.2 -> 0.8.2
Date: Thu, 03 Apr 2025 17:59:25 +0000
Message-ID: <395559.c2776547448@nixpkgs.nixlore.dev>
In-Reply-To: <395559@nixpkgs.nixlore.dev>
References: <395559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395559#issuecomment-2776547448
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey folks, regarding the version info printing `(devel)`, it only happens if the version value is not passed as a linker flag when building it (e.g. development builds)
> 
> I am [setting it in the release workflow](https://github.com/idursun/jjui/blob/e38cb6478292690bbc13c9a35bf73e38607f2582/.github/workflows/release.yml#L42) like so
> 
> ```
> go build -ldflags="-X 'main.Version=$VERSION'" -o release/jjui-$VERSION-${{ matrix.os }}-${{ matrix.arch }}${{matrix.extension}} cmd/jjui/main.go
> ```
> 
> I don't know the nix equivalent of this though.

That makes sense. [According to the documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#ldflags-var-go-ldflags) that's exactly what people are doing:

> A string list of flags to pass to the Go linker tool via the `-ldflags` argument of `go build`. Possible values can be retrieved by running `go tool link --help`.
> The most common use case for this argument is to make the resulting executable aware of its own version by injecting the value of string variable using the `-X` flag. For example:
> 
> ```nix
> {
>   ldflags = [
>     "-X main.Version=${version}"
>     "-X main.Commit=${version}"
>   ];
> }
> ```
> 

Issue is that that doesn't change anything when I rebuild it with that added. I'll look further into it later, but I think it's fine if that's part of another PR.
