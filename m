From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Superfluous use of `finalAttrs.{pname,version}` introducing overriding traps
Date: Thu, 30 May 2024 08:55:26 +0000
Message-ID: <310373.c2139080244@nixpkgs.nixlore.dev>
In-Reply-To: <310373@nixpkgs.nixlore.dev>
References: <310373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-2139080244
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the root cause for this issue is that maintainers do not want to repeat the version number for `src` and `version` attributes. But `src.rev` and `version` are usually not identical either (i.e. `refs/tags/x.y.z` vs. `x.y.z`).

Maybe we can try to embed version numbers into `src` directly, use `src` as an input and then set `inherit (src) version;` in the derivation.

Example:

```nix
{
  stdenv,
  fetchFromGitHub,
  src ? fetchFromGitHub {
    owner = "foobar";
    repo = "foo";
    version = "1.2.3";
    tagPrefix = "v";
    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  },
}:
stdenv.mkDerivation {
  pname = "foobar";
  inherit (src) version;

  inherit src;
}
```

Obviously we would have to implement `version` for all common fetchers, while some will need some extras such as `tagPrefix`.

In the case of `fetchFromGitHub`:

```nix
rev = if rev == null then
  "refs/tags/${toString tagPrefix}${version}"
else rev;
``` 

I think this could be a viable way forward, as it makes overriding sources much easier, while directly tying `version` to `src`.
